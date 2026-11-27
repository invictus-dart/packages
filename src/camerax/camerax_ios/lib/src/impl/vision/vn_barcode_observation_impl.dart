import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';
import '../camerax.g.dart';
import '../common.dart';
import 'vn_rectangle_observation_impl.dart';

final class VNBarcodeObservationImpl extends VNRectangleObservationImpl
    implements VNBarcodeObservation {
  @override
  final VNBarcodeObservationProxyApi api;
  @override
  final double confidence;
  @override
  final Rect<double> boundingBox;
  @override
  final Point<double> bottomLeft;
  @override
  final Point<double> bottomRight;
  @override
  final Point<double> topLeft;
  @override
  final Point<double> topRight;
  @override
  final String? payloadStringValue;
  @override
  final VNBarcodeSymbology symbology;

  VNBarcodeObservationImpl.internal(
    this.api, {
    required this.confidence,
    required this.boundingBox,
    required this.bottomLeft,
    required this.bottomRight,
    required this.topLeft,
    required this.topRight,
    required this.payloadStringValue,
    required this.symbology,
  });
}

extension VNBarcodeSymbologyX on VNBarcodeSymbology {
  VNBarcodeSymbologyApi get api => VNBarcodeSymbologyApi.values[index];
}

extension VNBarcodeSymbologyApiX on VNBarcodeSymbologyApi {
  VNBarcodeSymbology get impl => VNBarcodeSymbology.values[index];
}

extension VNBarcodeObservationProxyApiX on VNBarcodeObservationProxyApi {
  Future<VNBarcodeObservation> impl() async {
    final api = this;
    final confidence = await api.getConfidence();
    final boundingBox = await api.getBoundingBox().then((e) => e.impl);
    final bottomLeft = await api.getBottomLeft().then((e) => e.impl);
    final bottomRight = await api.getBottomRight().then((e) => e.impl);
    final topLeft = await api.getTopLeft().then((e) => e.impl);
    final topRight = await api.getTopRight().then((e) => e.impl);
    final payloadStringValue = await api.getPayloadStringValue();
    final symbology = await api.getSymbology().then((e) => e.impl);
    return VNBarcodeObservationImpl.internal(
      api,
      confidence: confidence,
      boundingBox: boundingBox,
      bottomLeft: bottomLeft,
      bottomRight: bottomRight,
      topLeft: topLeft,
      topRight: topRight,
      payloadStringValue: payloadStringValue,
      symbology: symbology,
    );
  }
}
