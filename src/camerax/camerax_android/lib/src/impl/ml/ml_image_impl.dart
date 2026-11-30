import 'dart:io';

import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';

final class MlImageImpl implements MlImage {
  final InputImage inputImage;

  MlImageImpl.internal(this.inputImage);
}

final class MlImageChannelImpl extends MlImageChannel {
  @override
  MlImage createWithUri(Uri uri) {
    final image = InputImage.fromFilePath(uri);
    return MlImageImpl.internal(image);
  }

  @override
  MlImage createWithFile(File file) {
    final image = InputImage.fromFilePath(file.uri);
    return MlImageImpl.internal(image);
  }
}

extension MlImageX on MlImage {
  InputImage get inputImage {
    final image = this;
    if (image is! MlImageImpl) throw TypeError();
    return image.inputImage;
  }
}

extension Ml$InputImageX on InputImage {
  Future<Size<int>> getSize() async {
    final width = await getWidth();
    final height = await getHeight();
    return Size(width, height);
  }
}
