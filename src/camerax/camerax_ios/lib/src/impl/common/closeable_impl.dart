import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';
import 'auto_closeable_impl.dart';

abstract base class CloseableImpl extends AutoCloseableImpl
    implements Closeable {
  @override
  CloseableProxyApi get api;
}
