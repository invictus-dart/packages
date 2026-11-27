import '../../../api.dart';
import '../../camerax.g.dart';

final class InputImageImpl implements InputImage {
  final InputImageProxyApi api;

  InputImageImpl.internal(this.api);

  @override
  Future<int> getWidth() => api.getWidth();
  @override
  Future<int> getHeight() => api.getHeight();
}

final class InputImageChannelImpl extends InputImageChannel {
  @override
  InputImage fromFilePath(Uri imageUri) {
    final api = InputImageProxyApi.fromFilePath(imageUri: '$imageUri');
    return InputImageImpl.internal(api);
  }
}

extension InputImageX on InputImage {
  InputImageProxyApi get api {
    final impl = this;
    if (impl is! InputImageImpl) throw TypeError();
    return impl.api;
  }
}
