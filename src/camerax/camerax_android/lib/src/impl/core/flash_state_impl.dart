import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';

extension FlashStateApiX on FlashStateApi {
  FlashState get impl => FlashState.values[index];
}
