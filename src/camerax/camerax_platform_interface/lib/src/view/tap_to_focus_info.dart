import '../common.dart';
import 'camera_controller.dart';

abstract interface class TapToFocusInfo {
  CameraController$TapToFocus get focusState;
  Point<double>? get tapPoint;
}
