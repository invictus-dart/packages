import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';
import '../camerax.g.dart';
import '../common.dart';
import '../core.dart';
import 'ml_object_impl.dart';

final class MlAnalyzer$ResultImpl implements MlAnalyzer$Result {
  final AVAnalyzer$Result result;

  MlAnalyzer$ResultImpl.internal(this.result);

  @override
  List<MlObject> get objects =>
      result.objects.map((e) => e.mlObjectOrNull).nonNulls.toList();
}

final class MlAnalyzerImpl extends ImageAnalysis$AnalyzerImpl
    implements MlAnalyzer {
  final AVAnalyzer analyzer;

  MlAnalyzerImpl.internal(this.analyzer);

  @override
  ImageAnalysisAnalyzerProxyApi get api => analyzer.api;
}

final class MlAnalyzerChannelImpl extends MlAnalyzerChannel {
  @override
  MlAnalyzer create({
    List<MlObjectType>? types,
    required Consumer<MlAnalyzer$Result> consumer,
  }) {
    types ??= MlObjectType.values;
    final analyzer = AVAnalyzer(
      types: types.map((e) => e.avMetadataObjectType).toList(),
      consumer: Consumer(accept: (e) => consumer.accept(e.mlAnalyzerResult)),
    );
    return MlAnalyzerImpl.internal(analyzer);
  }
}

extension Ml$AVAnalyzer$ResultX on AVAnalyzer$Result {
  MlAnalyzer$Result get mlAnalyzerResult =>
      MlAnalyzer$ResultImpl.internal(this);
}
