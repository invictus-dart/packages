import '../../api.dart';
import '../camerax.g.dart';
import 'vn_detected_object_observation_impl.dart';

abstract base class VNRectangleObservationImpl
    extends VNDetectedObjectObservationImpl
    implements VNRectangleObservation {
  @override
  VNRectangleObservationProxyApi get api;
}
