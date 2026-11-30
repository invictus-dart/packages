import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';
import '../camerax.g.dart';
import '../common.dart';
import '../core.dart';
import 'av_metadata_object_impl.dart';

final class AVAnalyzer$ResultImpl implements AVAnalyzer$Result {
  final AVAnalyzerResultProxyApi api;
  @override
  final List<AVMetadataObject> objects;

  AVAnalyzer$ResultImpl.internal(this.api, {required this.objects});
}

final class AVAnalyzerImpl extends ImageAnalysis$AnalyzerImpl
    implements AVAnalyzer {
  @override
  final AVAnalyzerProxyApi api;

  AVAnalyzerImpl.internal(this.api);
}

final class AVAnalyzerChannelImpl extends AVAnalyzerChannel {
  @override
  AVAnalyzer create({
    List<AVMetadataObjectType>? types,
    required Consumer<AVAnalyzer$Result> consumer,
  }) {
    final api = AVAnalyzerProxyApi(
      types: types?.map((e) => e.api).toList(),
      consumer: consumer.api,
    );
    return AVAnalyzerImpl.internal(api);
  }
}

extension AVAnalyzerResultProxyApiX on AVAnalyzerResultProxyApi {
  Future<AVAnalyzer$Result> impl() async {
    final api = this;
    final objects = await api.getObjects().then(
      (e) => Future.wait(e.map((e) => e.impl())),
    );
    return AVAnalyzer$ResultImpl.internal(this, objects: objects);
  }
}
