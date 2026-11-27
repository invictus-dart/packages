import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import 'vn_observation.dart';

abstract interface class VNDetectedObjectObservation implements VNObservation {
  Rect<double> get boundingBox;
}
