import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';

extension LowLightBoostStateApiX on LowLightBoostStateApi {
  LowLightBoostState get impl => LowLightBoostState.values[index];
}
