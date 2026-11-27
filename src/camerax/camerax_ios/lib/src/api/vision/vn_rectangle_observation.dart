import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import 'vn_detected_object_observation.dart';

abstract interface class VNRectangleObservation
    implements VNDetectedObjectObservation {
  Point<double> get bottomLeft;
  Point<double> get bottomRight;
  Point<double> get topLeft;
  Point<double> get topRight;
}
