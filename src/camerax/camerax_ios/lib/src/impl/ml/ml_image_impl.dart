import 'dart:io';

import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';

final class MlImageImpl implements MlImage {
  final VNImageRequestHandler handler;

  MlImageImpl.internal(this.handler);
}

final class MlImageChannelImpl extends MlImageChannel {
  @override
  MlImage createWithUri(Uri uri) {
    final handler = VNImageRequestHandler.uri(uri);
    return MlImageImpl.internal(handler);
  }

  @override
  MlImage createWithFile(File file) {
    final handler = VNImageRequestHandler.uri(file.uri);
    return MlImageImpl.internal(handler);
  }
}

extension MlImageX on MlImage {
  VNImageRequestHandler get handler {
    final impl = this;
    if (impl is! MlImageImpl) throw TypeError();
    return impl.handler;
  }
}
