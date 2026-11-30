import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';
import '../camerax.g.dart';
import '../common.dart';
import '../core.dart';
import '../mlkit.dart';
import 'ml_object_impl.dart';

final class MlAnalyzer$ResultImpl implements MlAnalyzer$Result {
  final MlKitAnalyzer$Result result;
  @override
  final List<MlObject> objects;

  MlAnalyzer$ResultImpl.internal(this.result, this.objects);
}

final class MlAnalyzerImpl extends ImageAnalysis$AnalyzerImpl
    implements MlAnalyzer {
  final MlKitAnalyzer analyzer;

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
    final formats = types.map((e) => e.formatOrNull).nonNulls.toList();
    final detectors = <Detector>[
      if (formats.isNotEmpty)
        BarcodeScanner.options(
          BarcodeScannerOptionsImpl.internal(
            BarcodeScannerOptionsProxyApi.build(
              formats: formats.map((e) => e.api).toList(),
            ),
          ),
        ),
      if (types.contains(MlObjectType.face))
        FaceDetector.options(
          FaceDetectorOptionsImpl.internal(
            FaceDetectorOptionsProxyApi.build(enableTracking: true),
          ),
        ),
    ];
    final analyzer = MlKitAnalyzer(
      detectors: detectors,
      targetCoordinateSystem: ImageAnalysis$CoordinateSystem.viewReferenced,
      consumer: Consumer(
        accept: (e) async {
          final res = await e.mlAnalyzerResult(detectors);
          consumer.accept(res);
        },
      ),
    );
    return MlAnalyzerImpl.internal(analyzer);
  }
}

extension Ml$MlKitAnalyzer$ResultX on MlKitAnalyzer$Result {
  Future<MlAnalyzer$Result> mlAnalyzerResult(List<Detector> detectors) async {
    final objects = <MlObject>[];
    final barcodeScanners = detectors.whereType<BarcodeScanner>();
    final faceDetectors = detectors.whereType<FaceDetector>();
    for (var detector in barcodeScanners) {
      final codeObjects = await getValue(
        detector,
      ).then((e) => e?.map((e1) => e1.mlCodeObject(imageSize: null)).toList());
      if (codeObjects == null) continue;
      objects.addAll(codeObjects);
    }
    for (var detector in faceDetectors) {
      final faceObjects = await getValue(
        detector,
      ).then((e) => e?.map((e1) => e1.mlFaceObject(imageSize: null)).toList());
      if (faceObjects == null) continue;
      objects.addAll(faceObjects);
    }
    return MlAnalyzer$ResultImpl.internal(this, objects);
  }
}
