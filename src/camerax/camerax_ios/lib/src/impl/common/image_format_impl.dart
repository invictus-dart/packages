import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';

extension ImageFormatApiX on ImageFormatApi {
  ImageFormat get impl => ImageFormat.values[index];
}
