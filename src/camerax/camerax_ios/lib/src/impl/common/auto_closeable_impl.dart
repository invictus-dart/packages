import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';

abstract base class AutoCloseableImpl implements AutoCloseable {
  AutoCloseableProxyApi get api;

  @override
  Future<void> close() => api.close();
}
