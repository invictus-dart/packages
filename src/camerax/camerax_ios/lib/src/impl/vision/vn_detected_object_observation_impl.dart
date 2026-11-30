import '../../api.dart';
import '../camerax.g.dart';
import 'vn_observation_impl.dart';

abstract base class VNDetectedObjectObservationImpl extends VNObservationImpl
    implements VNDetectedObjectObservation {
  @override
  VNDetectedObjectObservationProxyApi get api;
}
