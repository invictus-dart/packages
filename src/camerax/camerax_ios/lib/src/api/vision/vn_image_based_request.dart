import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import 'vn_request.dart';

abstract interface class VNImageBasedRequest implements VNRequest {
  Future<Rect<double>> getRegionOfInterest();
  Future<void> setRegionOfInterest(Rect<double> value);
}
