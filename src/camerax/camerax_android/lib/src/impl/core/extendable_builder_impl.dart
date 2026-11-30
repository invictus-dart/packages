import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';

abstract base class ExtendableBuilderImpl<T> implements ExtendableBuilder<T> {
  ExtendableBuilderProxyApi get api;
}

extension ExtendableBuilderX on ExtendableBuilder {
  ExtendableBuilderProxyApi get api {
    final impl = this;
    if (impl is! ExtendableBuilderImpl) throw TypeError();
    return impl.api;
  }
}
