import '../../feature/download/state/download_state.dart';
import '../../feature/episode/state/episode_state.dart';
import '../../feature/player/state/audio_state.dart';
import '../../feature/podcast/state/podcast_state.dart';
import '../../feature/settings/state/setting_state.dart';
import '../../feature/settings/state/tsacdop_settings.dart';
import '../misc/logger.dart';

/// Class to hold all state objects.
class MetaState {
  final TsacdopSettings settingState;
  final PodcastState podcastState;
  final EpisodeState episodeState;
  final DownloadState downloadState;
  final AudioState? audioState;
  final bool background;

  const new _({
    required this.settingState,
    required this.podcastState,
    required this.episodeState,
    required this.downloadState,
    required this.audioState,
    required this.background,
  });

  static Future<MetaState> create() async {
    final settingState = SettingState();
    final podcastState = PodcastState();
    final episodeState = EpisodeState();
    final downloadState = DownloadState();
    final audioState = AudioState();

    final meta = MetaState._(
      settingState: settingState,
      podcastState: podcastState,
      episodeState: episodeState,
      downloadState: downloadState,
      audioState: audioState,
      background: false,
    );

    podcastState.meta = meta;
    episodeState.meta = meta;
    downloadState.meta = meta;
    audioState.meta = meta;

    await Logger.instance.log("Setting state initializing.");
    await settingState.init();
    await Logger.instance.log("Podcast state initializing.");
    await podcastState.init();
    await Logger.instance.log("Episode state initializing.");
    await episodeState.init();
    await Logger.instance.log("Download state initializing.");
    await downloadState.init();
    await Logger.instance.log("Audio state initializing.");
    await audioState.init();

    return meta;
  }

  static Future<MetaState> createBackground() async {
    final settingState = BackgroundSettingState();
    final podcastState = PodcastState();
    final episodeState = EpisodeState();
    final downloadState = DownloadState();

    final meta = MetaState._(
      settingState: settingState,
      podcastState: podcastState,
      episodeState: episodeState,
      downloadState: downloadState,
      audioState: null,
      background: true,
    );

    podcastState.meta = meta;
    episodeState.meta = meta;
    downloadState.meta = meta;

    await Logger.instance.log("Background setting state initializing.");
    await settingState.init();
    await Logger.instance.log("Podcast state initializing.");
    await podcastState.init();
    await Logger.instance.log("Episode state initializing.");
    await episodeState.init();
    await Logger.instance.log("Download state initializing.");
    await downloadState.init();

    return meta;
  }
}
