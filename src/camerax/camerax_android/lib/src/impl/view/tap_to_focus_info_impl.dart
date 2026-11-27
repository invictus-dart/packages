import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';
import '../common.dart';
import 'camera_controller_impl.dart';

final class TapToFocusInfoImpl implements TapToFocusInfo {
  final TapToFocusInfoProxyApi api;

  TapToFocusInfoImpl.internal(this.api);

  @override
  CameraController$TapToFocus get focusState => api.focusState.impl;

  @override
  Point<double>? get tapPoint => api.tapPoint?.impl;
}

extension TapToFocusInfoProxyApiX on TapToFocusInfoProxyApi {
  TapToFocusInfo get impl => TapToFocusInfoImpl.internal(this);
}
