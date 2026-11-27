import '../../api.dart';
import '../camerax.g.dart';

abstract base class VNObservationImpl implements VNObservation {
  VNObservationProxyApi get api;
}
