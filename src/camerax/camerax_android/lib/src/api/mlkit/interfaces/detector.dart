import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../common.dart';

abstract interface class Detector<T> implements Closeable {
  Future<T> process(InputImage image);
}
