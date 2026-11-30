import '../../api.dart';
import '../camerax.g.dart';
import 'vn_request_impl.dart';

final class VNImageRequestHandlerImpl implements VNImageRequestHandler {
  final VNImageRequestHandlerProxyApi api;

  VNImageRequestHandlerImpl.internal(this.api);

  @override
  Future<void> perform(List<VNRequest> requests) =>
      api.perform(requests.map((e) => e.api).toList());
}

final class VNImageRequestHandlerChannelImpl
    extends VNImageRequestHandlerChannel {
  @override
  VNImageRequestHandler createWithUri(Uri uri) {
    final api = VNImageRequestHandlerProxyApi.url(url: '$uri');
    return VNImageRequestHandlerImpl.internal(api);
  }
}
