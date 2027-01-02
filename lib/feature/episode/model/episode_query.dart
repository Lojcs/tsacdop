import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:equatable/equatable.dart';

import '../../../core/service/database.dart';
import '../../group/model/podcast_group.dart';
import '../../home/model/tab_configuration.dart';
import '../../podcast/model/podcast_brief.dart';
import '../../podcast/state/podcast_state.dart';

@CopyWith()
class EpisodeQuery({
  final List<String>? groupIds,
  final List<String>? excludedGroupIds,
  final List<String>? podcastIds,
  final List<String>? excludedPodcastIds,
  final List<int>? episodeIds,
  final List<int>? excludedEpisodeIds,
  final List<String>? episodeUrls,
  final List<String>? excludedEpisodeUrls,
  final List<String>? episodeTitles,
  final List<String>? excludedEpisodeTitles,
  final List<String>? likeEpisodeTitles,
  final List<String>? excludedLikeEpisodeTitles,
  final Sorter? sortBy,
  final SortOrder sortOrder = SortOrder.desc,

  /// List of parameters to limit range on.
  final List<Sorter>? rangeParameters,

  /// Upper and lower bounds for each range parameter. Use -1 for unbounded.
  final List<(int, int)>? rangeDelimiters,
  final int limit = -1,
  final int offset = -1,
  final bool? filterNew,
  final bool? filterLiked,
  final bool? filterPlayed,
  final bool? filterDownloaded,
  final bool? filterDuplicateVersions,
  final bool? filterAutoDownload,
  final bool? filterInteracted,

  /// Custom sql filters.
  final List<String>? customFilters,

  /// Arguments for the custom sql filters.
  final List<String>? customArguments,
}) with Equatable {
  @override
  List<Object?> get props => [
    groupIds,
    excludedGroupIds,
    podcastIds,
    excludedPodcastIds,
    episodeIds,
    excludedEpisodeIds,
    episodeUrls,
    excludedEpisodeUrls,
    episodeTitles,
    excludedEpisodeTitles,
    likeEpisodeTitles,
    excludedLikeEpisodeTitles,
    sortBy,
    sortOrder,
    rangeParameters,
    rangeDelimiters,
    limit,
    offset,
    filterNew,
    filterLiked,
    filterPlayed,
    filterDownloaded,
    filterDuplicateVersions,
    filterAutoDownload,
    filterInteracted,
    customFilters,
    customArguments,
  ];
}
