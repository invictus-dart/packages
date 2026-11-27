import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';
import '../camerax.g.dart';
import '../common.dart';
import 'vn_request_impl.dart';

abstract base class VNImageBasedRequestImpl extends VNRequestImpl
    implements VNImageBasedRequest {
  @override
  VNImageBasedRequestProxyApi get api;

  @override
  Future<Rect<double>> getRegionOfInterest() =>
      api.getRegionOfInterest().then((e) => e.impl);

  @override
  Future<void> setRegionOfInterest(Rect<double> value) =>
      api.setRegionOfInterest(value.api);
}
