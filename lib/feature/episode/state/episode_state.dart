import 'package:material_ui/material_ui.dart';

import '../../../core/state/meta_state.dart';
import '../../../generated/l10n.dart';
import '../../../core/service/database.dart';
import '../../podcast/model/podcast_brief.dart';
import '../../group/model/podcast_group.dart';
import '../../home/model/tab_configuration.dart';
import '../../player/state/audio_state.dart';
import '../model/episode_brief.dart';

import '../../player/model/play_history.dart';
import '../../download/state/download_state.dart';
import '../../podcast/state/podcast_state.dart';
import '../../settings/state/tsacdop_settings.dart';
import '../model/episode_query.dart';

/// Global class to manage [EpisodeBrief] field updates.
class EpisodeState extends ChangeNotifier {
  final DBHelper _dbHelper = DBHelper();

  TsacdopSettings get _settingState => _meta.settingState;
  AudioState? get _audioState => _meta.audioState;
  DownloadState get _downloadState => _meta.downloadState;
  PodcastState get _podcastState => _meta.podcastState;
  bool get _background => _meta.background;
  late final MetaState _meta;
  set meta(MetaState meta) => _meta = meta;

  final Map<EpisodeQuery, List<int>> _queryCache = {};

  /// episode id : EpisodeBrief
  final Map<int, EpisodeBrief> _episodeMap = {};

  /// episode id : EpisodeBrief
  final Map<int, EpisodeBrief> _remoteEpisodeMap = {};

  int _remoteId = -1;
  // using Id here to reduce memory footprint.

  /// Set of deleted episode ids.
  final Set<int> deletedIds = {};

  /// Deleted episode placeholder object.
  late final EpisodeBrief deletedEpisode = EpisodeBrief.user(
    title: S.current.deleted,
    enclosureUrl: "",
    pubDate: 0,
    showNotes: S.current.deletedEpisodeDesc,
    enclosureDuration: 0,
    enclosureSize: 0,
    mediaId: "",
  );

  /// Convenience operator for getting the [EpisodeBrief] of an episode.
  EpisodeBrief operator [](int id) =>
      _episodeMap[id] ??
      _remoteEpisodeMap[id] ??
      (deletedIds.contains(id) ? deletedEpisode : _episodeMap[id]!);

  bool _globalChange = false;

  /// Flips to indicate that something changed.
  bool get globalChange => _globalChange;

  Set<int> _changedIds = {};

  /// Ids changed in last update
  Set<int> get changedIds => _changedIds;

  set changedIds(List<int> changedIds) {
    _changedIds = changedIds.toSet();
    if (changedIds.isNotEmpty) {
      _globalChange = _globalChange;
      _queryCache.clear();
      notifyListeners();
    }
  }

  EpisodeState();

  Future<void> init() async {}

  /// Ensures the episodes with the given ids are cached.
  /// Returns the ids not found in database.
  Future<List<int>> cacheEpisodes(List<int> episodeIds) async {
    List<int> missingIds = [];
    for (var id in episodeIds) {
      if (!_episodeMap.containsKey(id)) {
        missingIds.add(id);
      }
    }
    if (missingIds.isNotEmpty) {
      List<int> foundIds = await getEpisodes(
        EpisodeQuery(episodeIds: missingIds),
      );
      return missingIds.where((id) => !foundIds.contains(id)).toList();
    } else {
      return [];
    }
  }

  /// Queries the database with the provided query and returns found episodes.
  /// Filters are tri-state (null - no filter, true - only, false - exclude)
  Future<List<int>> getEpisodes(EpisodeQuery query) async {
    if (!_background) _settingState.lastUsedTime.set(DateTime.now());
    List<int> ids;
    if (_queryCache.containsKey(query)) {
      ids = _queryCache[query]!;
    } else {
      List<EpisodeBrief> episodes = await _dbHelper.getEpisodesWithQuery(query);
      for (var episode in episodes) {
        _episodeMap[episode.id] = episode;
      }
      ids = episodes.map((ep) => ep.id).toList();
    }
    return ids;
  }

  /// Gets the versions of the episode with [id] and populates their versions fields.
  Future<void> populateEpisodeVersions(int id) async {
    assert(_episodeMap.keys.contains(id), "Populate called with unknown id");
    List<EpisodeBrief> versions = await _dbHelper.populateReturnVersions(
      _episodeMap[id]!,
      force: true,
    );
    for (var version in versions) {
      _episodeMap[version.id] = version;
    }
  }

  /// Call this only when an episode is removed from the database
  Future<void> deleteEpisodes(
    List<int> ids, {
    bool deleteFromDatabase = true,
  }) async {
    final downloaded = await getEpisodes(
      EpisodeQuery(episodeIds: ids, filterDownloaded: true),
    );
    for (var id in downloaded) {
      await _downloadState.removeDownload(id);
    }
    for (var id in ids) {
      if (_episodeMap.remove(id) != null) deletedIds.add(id);
    }
    if (deleteFromDatabase) await _dbHelper.deleteLocalEpisodes(ids);
  }

  List<int> addRemoteEpisodes(Iterable<EpisodeBrief> episodes) {
    List<int> ids = [];
    for (var episode in episodes) {
      int id = _remoteId--;
      ids.add(id);
      _remoteEpisodeMap[id] = episode.copyWith(id: id);
    }
    changedIds = ids;
    return ids;
  }

  void removeRemoteEpisodes(List<int> episodeIds) {
    _remoteEpisodeMap.removeWhere((id, _) => episodeIds.contains(id));
    changedIds = episodeIds;
  }

  /// Sets the episodes as liked
  Future<void> setLiked(List<int> ids) async {
    assert(
      ids.every((id) => _episodeMap.keys.contains(id)),
      "setLiked called with unknown id",
    );
    await _dbHelper.setLiked(ids);
    for (var id in ids) {
      _episodeMap[id] = _episodeMap[id]!.copyWith(isLiked: true);
    }
    changedIds = ids;
  }

  /// Sets the episodes as not liked
  Future<void> unsetLiked(List<int> ids) async {
    assert(
      ids.every((id) => _episodeMap.keys.contains(id)),
      "unsetLiked called with unknown id",
    );
    await _dbHelper.setUnliked(ids);
    for (var id in ids) {
      _episodeMap[id] = _episodeMap[id]!.copyWith(isLiked: false);
    }
    changedIds = ids;
  }

  /// Sets the episodes as not new
  Future<void> unsetNew(List<int> ids) async {
    assert(
      ids.every((id) => _episodeMap.keys.contains(id)),
      "unsetNew called with unknown id",
    );
    await _dbHelper.removeEpisodesNewMark(ids);
    for (var id in ids) {
      _episodeMap[id] = _episodeMap[id]!.copyWith(isNew: false);
    }
    changedIds = ids;
  }

  /// Checks the conditions for which an episode's new mark might be removed
  /// If they are satisfied removes the mark.
  /// Call after syncs, interactions and plays.
  Future<void> checkUnsetNew(List<int> ids, {required bool syncing}) async {
    assert(
      ids.every((id) => _episodeMap.keys.contains(id)),
      "checkUnsetNew called with unknown id",
    );
    if (_settingState.unmarkNewWaitForSync.get() && !syncing) {
      return;
    }
    var hasCondition = false;
    final combinator = _settingState.unmarkNewRequirementCombinator.get();
    final startingValue = combinator == .all;
    var episodes = ids
        .map((id) => (_episodeMap[id]!, startingValue))
        .where((e) => e.$1.isNew)
        .toList();
    if (_settingState.unmarkNewRequireInteracted.get()) {
      hasCondition = true;
      episodes = episodes
          .map((e) => (e.$1, combinator.combine(e.$2, e.$1.isInteracted)))
          .toList();
    }
    if (_settingState.unmarkNewRequirePlayed.get()) {
      hasCondition = true;
      episodes = episodes
          .map((e) => (e.$1, combinator.combine(e.$2, e.$1.isPlayed)))
          .toList();
    }
    final duration = _settingState.unmarkNewRequireAgeMin.get();
    if (duration != Duration.zero) {
      hasCondition = true;
      episodes = episodes
          .map(
            (e) => (
              e.$1,
              combinator.combine(
                e.$2,
                duration >=
                    DateTime.fromMillisecondsSinceEpoch(e.$1.pubDate)
                        .toLocal()
                        .difference(DateTime.now()),
              ),
            ),
          )
          .toList();
    }
    if (hasCondition) {
      await unsetNew(
        episodes.map((e) => e.$2 ? e.$1.id : null).nonNulls.toList(),
      );
    }
  }

  /// Sets the episodes as played
  Future<void> setPlayed(
    List<int> ids, {
    double seekValue = 1,
    int seconds = 0,
  }) async {
    assert(
      ids.every((id) => _episodeMap.keys.contains(id)),
      "setPlayed called with unknown id",
    );
    await checkUnsetNew(ids, syncing: false);
    for (var id in ids) {
      final history = PlayHistory(
        episodeId: id,
        title: _episodeMap[id]!.title,
        url: _episodeMap[id]!.enclosureUrl,
        seconds: seconds,
        seekValue: seekValue,
      );
      await _dbHelper.saveHistory(history);
      _episodeMap[id] = _episodeMap[id]!.copyWith(isPlayed: true);
    }
    changedIds = ids;
  }

  /// Sets the episodes as not played
  Future<void> unsetPlayed(List<int> ids) async {
    assert(
      ids.every((id) => _episodeMap.keys.contains(id)),
      "unsetPlayed called with unknown id",
    );
    await _dbHelper.unsetListened(
      ids.map((id) => _episodeMap[id]!.enclosureUrl).toList(),
    );
    for (var id in ids) {
      _episodeMap[id] = _episodeMap[id]!.copyWith(isPlayed: false);
    }
    changedIds = ids;
  }

  /// Sets the episode as downloaded and saves its mediaId, download task id
  /// size and duration
  /// Doesn't start the download.
  Future<void> setDownloaded(
    int episodeId, {
    required String mediaId,
    int? size,
    int? duration,
  }) async {
    assert(
      _episodeMap.keys.contains(episodeId),
      "setDownloaded called with unknown id",
    );
    await _dbHelper.setDownloaded(
      episodeId,
      mediaId: mediaId,
      size: size ?? _episodeMap[episodeId]!.enclosureSize,
      duration: duration ?? _episodeMap[episodeId]!.enclosureDuration,
    );
    _episodeMap[episodeId] = _episodeMap[episodeId]!.copyWith(
      mediaId: mediaId,
      isDownloaded: true,
    );
    changedIds = [episodeId];
    if (!_background) {
      await _audioState!.updateEpisodeMediaID(_episodeMap[episodeId]!);
    }
  }

  /// Sets the episode as not downloaded and sets its mediaId to its enclosureUrl
  /// Doesn't remove the download.
  Future<void> unsetDownloaded(int episodeId) async {
    assert(
      _episodeMap.keys.contains(episodeId),
      "unsetDownloaded called with unknown id",
    );
    await _dbHelper.unsetDownloaded(
      episodeId,
      enclosureUrl: _episodeMap[episodeId]!.enclosureUrl,
    );
    _episodeMap[episodeId] = _episodeMap[episodeId]!.copyWith(
      mediaId: _episodeMap[episodeId]!.enclosureUrl,
      isDownloaded: false,
    );
    changedIds = [episodeId];
    if (!_background) {
      await _audioState!.updateEpisodeMediaID(_episodeMap[episodeId]!);
    }
  }

  /// Sets the display version for all non downloaded versions of the episode
  Future<void> setDisplayVersion(int id) async {
    assert(
      _episodeMap.keys.contains(id),
      "setDisplayVersion called with unknown id",
    );
    await _dbHelper.setDisplayVersion(_episodeMap[id]!);
    await populateEpisodeVersions(id);
    changedIds = _episodeMap[id]!.versions!.toList();
  }

  /// Sets the episode as interacted
  Future<void> setInteracted(int id) async {
    assert(_episodeMap.keys.contains(id), "setLiked called with unknown id");
    final episode = _episodeMap[id]!;
    if (!episode.isInteracted) {
      await _dbHelper.setInteracted(id);
      _episodeMap[id] = _episodeMap[id]!.copyWith(isInteracted: true);
      await checkUnsetNew([id], syncing: false);
      changedIds = [id];
    }
  }
}
