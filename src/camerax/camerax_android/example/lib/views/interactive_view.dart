import 'dart:io';
import 'dart:ui' as ui;

import 'package:camerax/camerax.dart' hide AspectRatio;
import 'package:camerax_android/camerax_android.dart';
import 'package:clover/clover.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../util.dart';
import '../view_models.dart';

class InteractiveView extends StatelessWidget {
  const InteractiveView({super.key});

  @override
  Widget build(BuildContext context) {
    final ratio = MediaQuery.devicePixelRatioOf(context);
    final viewModel = ViewModel.of<InteractiveViewModel>(context);
    final uri = viewModel.uri;
    final imageSize = viewModel.imageSize;
    final objects = viewModel.objects;
    final file = File.fromUri(uri);
    return Scaffold(
      appBar: AppBar(
        actions: file.isVideo
            ? null
            : [
                IconButton(
                  onPressed: () => viewModel.detect(),
                  icon: Icon(Symbols.pageview),
                ),
              ],
      ),
      body: SafeArea(
        child: file.isVideo
            ? InteractiveVideo.file(key: ValueKey(uri), file: file)
            : InteractiveViewer(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.file(file),
                    if (imageSize != null)
                      FittedBox(
                        fit: BoxFit.contain,
                        child: CustomPaint(
                          painter: ObjectsPainter(imageSize, objects),
                          size: ui.Size(
                            imageSize.width / ratio,
                            imageSize.height / ratio,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
      ),
    );
  }
}

class InteractiveVideo extends StatefulWidget {
  final File file;

  const InteractiveVideo.file({super.key, required this.file});

  @override
  State<InteractiveVideo> createState() => _InteractiveVideoState();
}

class _InteractiveVideoState extends State<InteractiveVideo> {
  late final VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.file(widget.file)..initialize();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _controller,
      builder: (context, videoPlayerValue, child) {
        if (videoPlayerValue.isInitialized) {
          return Column(
            mainAxisAlignment: .center,
            children: [
              Expanded(
                child: AspectRatio(
                  aspectRatio: videoPlayerValue.aspectRatio,
                  child: VideoPlayer(_controller),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      if (videoPlayerValue.isPlaying) {
                        _controller.pause();
                      } else {
                        _controller.play();
                      }
                    },
                    icon: Icon(
                      videoPlayerValue.isPlaying
                          ? Symbols.pause
                          : Symbols.play_arrow,
                    ),
                  ),
                  Expanded(
                    child: VideoProgressIndicator(
                      _controller,
                      allowScrubbing: true,
                      colors: VideoProgressColors(
                        playedColor: Theme.of(context).colorScheme.primary,
                        bufferedColor: Theme.of(context)
                            .colorScheme
                            .primaryContainer,
                      ),
                      padding: const EdgeInsets.only(
                        top: 20.0,
                        right: 20.0,
                        bottom: 20.0,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        } else {
          return const Offstage();
        }
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class ObjectsPainter extends CustomPainter {
  final Size<int> imageSize;
  final List<Object> objects;

  ObjectsPainter(this.imageSize, this.objects);

  @override
  void paint(ui.Canvas canvas, ui.Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..color = Colors.orange;
    for (var object in objects) {
      final corners = object.uiCorners(imageSize, size.width, size.height);
      // canvas.drawPoints(ui.PointMode.polygon, corners, paint);
      final path = Path()..addPolygon(corners, true);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is! ObjectsPainter || oldDelegate.objects != objects;
  }
}

extension on Object {
  List<ui.Offset> uiCorners(Size<int> imageSize, double scaleX, double scaleY) {
    final object = this;
    if (object is Barcode) {
      return object
          .corners(imageSize)
          .map((e) => e.uiPoint(scaleX, scaleY))
          .toList();
    }
    final bounds = object.bounds(imageSize);
    final left = bounds.left;
    final top = bounds.top;
    final right = bounds.right;
    final bottom = bounds.bottom;
    return [
      ui.Offset(left, top).scale(scaleX, scaleY),
      ui.Offset(right, top).scale(scaleX, scaleY),
      ui.Offset(right, bottom).scale(scaleX, scaleY),
      ui.Offset(left, bottom).scale(scaleX, scaleY),
    ];
  }
}

extension on Object {
  Rect<double> bounds(Size<int> imageSize) {
    switch (this) {
      case Barcode barcode:
        return ArgumentError.checkNotNull(
          barcode.boundingBox,
          'boundingBox',
        ).mlRect(imageSize);
      case Face face:
        return ArgumentError.checkNotNull(
          face.boundingBox,
          'boundingBox',
        ).mlRect(imageSize);
      default:
        throw TypeError();
    }
  }
}

extension on Barcode {
  List<Point<double>> corners(Size<int> imageSize) =>
      ArgumentError.checkNotNull(
        cornerPoints,
        'cornerPoints',
      ).map((e) => e.mlPoint(imageSize)).toList();
}

extension on Point<int> {
  Point<double> mlPoint(Size<int> imageSize) {
    final x = this.x / imageSize.width;
    final y = this.y / imageSize.height;
    return Point(x, y);
  }
}

extension on Rect<int> {
  Rect<double> mlRect(Size<int> imageSize) {
    final width = imageSize.width;
    final height = imageSize.height;
    final left = this.left / width;
    final top = this.top / height;
    final right = this.right / width;
    final bottom = this.bottom / height;
    return Rect(left, top, right, bottom);
  }
}

extension on Point<double> {
  ui.Offset uiPoint(double scaleX, double scaleY) =>
      ui.Offset(x, y).scale(scaleX, scaleY);
}
