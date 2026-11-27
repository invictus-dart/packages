import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';

extension CameraStateApiX on CameraStateApi {
  CameraState get impl => CameraState.values[index];
}
