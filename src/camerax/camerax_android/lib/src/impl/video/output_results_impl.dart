import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../camerax.g.dart';
import '../common.dart';

final class OutputResultsImpl implements OutputResults {
  final OutputResultsProxyApi api;

  OutputResultsImpl.internal(this.api);

  @override
  Uri? get outputUri => api.outputUri?.uriImpl;
}

extension OutputResultsProxyApiX on OutputResultsProxyApi {
  OutputResults get impl => OutputResultsImpl.internal(this);
}
