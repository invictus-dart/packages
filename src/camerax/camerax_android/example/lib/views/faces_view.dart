import 'dart:ui' as ui;

import 'package:camerax/camerax.dart';
import 'package:camerax_android/camerax_android.dart';
import 'package:material_ui/material_ui.dart';

class FacesView extends StatelessWidget {
  final List<Face> faces;

  const FacesView({super.key, required this.faces});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _FacesPainter(
        // devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
        devicePixelRatio: 1.0,
        faces: faces,
        strokeWidth: 2.0,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

class _FacesPainter extends CustomPainter {
  final double devicePixelRatio;
  final List<Face> faces;
  final double strokeWidth;
  final Color color;

  _FacesPainter({
    required this.devicePixelRatio,
    required this.faces,
    required this.strokeWidth,
    required this.color,
  });

  @override
  void paint(Canvas canvas, ui.Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.bevel
      ..strokeWidth = strokeWidth
      ..color = color;
    for (var face in faces) {
      final rect = ui.Rect.fromLTRB(
        face.bounds.left / devicePixelRatio,
        face.bounds.top / devicePixelRatio,
        face.bounds.right / devicePixelRatio,
        face.bounds.bottom / devicePixelRatio,
      );
      canvas.drawRect(rect, paint);
      final idPainter = TextPainter(
        text: TextSpan(
          text: '${face.trackingId}',
          style: TextStyle(color: color),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      idPainter.paint(canvas, rect.topLeft);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is! _FacesPainter ||
        oldDelegate.devicePixelRatio != devicePixelRatio ||
        oldDelegate.faces != faces ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.color != color;
  }

  @override
  bool? hitTest(Offset position) {
    return false;
  }
}

extension on Face {
  Rect<double> get bounds => boundingBox.mlRect;
}

extension on Rect<int> {
  Rect<double> get mlRect {
    final ratio = ui.PlatformDispatcher.instance.views.first.devicePixelRatio;
    final left = this.left / ratio;
    final top = this.top / ratio;
    final right = this.right / ratio;
    final bottom = this.bottom / ratio;
    return Rect(left, top, right, bottom);
  }
}
