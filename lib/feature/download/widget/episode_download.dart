import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../episode/state/episode_state.dart';
import '../state/download_state.dart';
import '../state/episode_task.dart';
import '../../../core/extension/extension_helper.dart';
import '../../../core/misc/custom_widget.dart';

class DownloadButton extends StatefulWidget {
  final int episodeId;
  const DownloadButton({required this.episodeId, super.key});
  @override
  State<DownloadButton> createState() => _DownloadButtonState();
}

class _DownloadButtonState extends State<DownloadButton> {
  void _deleteDownload(int episodeId) async {
    context.downloadState.removeDownload(episodeId);
    Fluttertoast.showToast(
      msg: context.s.downloadRemovedToast,
      gravity: ToastGravity.BOTTOM,
    );
  }

  Widget _buttonOnMenu(Widget widget, {required Function() onTap}) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      child: Container(
        height: 50.0,
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        alignment: Alignment.center,
        child: widget,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Selector<DownloadState, EpisodeTask?>(
      selector: (_, dState) {
        var task = dState.ongoingEpisodeTasks[widget.episodeId];
        return task;
      },
      builder: (context, task, _) {
        return Row(
          children: <Widget>[
            _downloadButton(task, context),
            AnimatedContainer(
              duration: Duration(seconds: 1),
              curve: Curves.ease,
              decoration: BoxDecoration(
                color: context.primaryColor,
                borderRadius: BorderRadius.all(Radius.circular(15.0)),
              ),
              height: 20.0,
              width:
                  (task?.status?.status == .running ||
                      task?.status?.status == .enqueued)
                  ? 50.0
                  : 0,
              alignment: Alignment.center,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  '${((task?.progress?.progress ?? 0) * 100).toInt()}%',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _downloadButton(EpisodeTask? task, BuildContext context) {
    switch (task?.status?.status) {
      case null:
        return Selector<EpisodeState, bool>(
          selector: (_, eState) => eState[widget.episodeId].isDownloaded,
          builder: (context, value, _) => _buttonOnMenu(
            SizedBox(
              height: 20,
              width: 20,
              child: CustomPaint(
                painter: value
                    ? DownloadPainter(
                        progressColor: context.primaryColor,
                        color: context.primaryColor,
                        fraction: 1,
                        progress: 1,
                      )
                    : DownloadPainter(
                        progressColor: context.primaryColor,
                        color:
                            Colors.grey[context.brightness == Brightness.light
                                ? 700
                                : 500],
                        fraction: 0,
                        progress: 0,
                      ),
              ),
            ),
            onTap: value
                ? () => _deleteDownload(widget.episodeId)
                : () => context.downloadState.manualDownload(context, [
                    widget.episodeId,
                  ]),
          ),
        );
      case .enqueued || .running || .waitingToRetry:
        return _buttonOnMenu(
          TweenAnimationBuilder(
            duration: Duration(milliseconds: 1000),
            tween: Tween(begin: 0.0, end: 1.0),
            builder: (context, dynamic fraction, child) => SizedBox(
              height: 20,
              width: 20,
              child: CustomPaint(
                painter: DownloadPainter(
                  color: context.primaryColor,
                  fraction: fraction,
                  progressColor: context.primaryColor,
                  progress: (task!.progress?.progress ?? 0),
                ),
              ),
            ),
          ),
          onTap: () => context.downloadState.pauseDownload(widget.episodeId),
        );
      case .complete:
        return _buttonOnMenu(
          SizedBox(
            height: 20,
            width: 20,
            child: CustomPaint(
              painter: DownloadPainter(
                progressColor: context.primaryColor,
                color: context.primaryColor,
                fraction: 1,
                progress: 1,
              ),
            ),
          ),
          onTap: () => _deleteDownload(widget.episodeId),
        );
      case .failed || .canceled || .notFound:
        return _buttonOnMenu(
          Icon(Icons.refresh, color: Colors.red),
          onTap: () => context.downloadState.retryDownload(widget.episodeId),
        );
      case .paused:
        return _buttonOnMenu(
          TweenAnimationBuilder(
            duration: Duration(milliseconds: 500),
            tween: Tween(begin: 0.0, end: 1.0),
            builder: (context, dynamic fraction, child) => SizedBox(
              height: 20,
              width: 20,
              child: CustomPaint(
                painter: DownloadPainter(
                  color: context.primaryColor,
                  fraction: 1,
                  progressColor: context.primaryColor,
                  progress: (task!.progress?.progress ?? 0),
                  pauseProgress: fraction,
                ),
              ),
            ),
          ),
          onTap: () => context.downloadState.resumeDownload(widget.episodeId),
        );
    }
  }
}
