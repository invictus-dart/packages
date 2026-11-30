import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';

final class FocusMeteringResultImpl implements FocusMeteringResult {
  final FocusMeteringResultProxyApi api;

  FocusMeteringResultImpl.internal(this.api);

  @override
  bool get isFocusSuccessful => api.isFocusSuccessful;
}

extension FocusMeteringResultProxyApiX on FocusMeteringResultProxyApi {
  FocusMeteringResult get impl => FocusMeteringResultImpl.internal(this);
}
