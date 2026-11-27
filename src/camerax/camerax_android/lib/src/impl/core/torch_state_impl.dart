import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';

extension TorchStateApiX on TorchStateApi {
  TorchState get impl => TorchState.values[index];
}
