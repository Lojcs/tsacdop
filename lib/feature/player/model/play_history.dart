import 'package:equatable/equatable.dart';

import '../../episode/state/episode_state.dart';

class PlayHistory extends Equatable {
  /// Episdoe title.
  final String title;

  /// Episode url
  final String url;

  /// Play record seconds.
  final int seconds;

  /// Play record count,
  final double seekValue;

  /// Listened date.
  final DateTime playdate;

  final int episodeId;

  PlayHistory({
    required this.title,
    required this.url,
    required this.seconds,
    required this.seekValue,
    DateTime? playdate,
    required this.episodeId,
  }) : playdate = playdate ?? DateTime.now();

  @override
  List<Object?> get props => [episodeId, seconds, playdate];
}
