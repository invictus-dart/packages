import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';
import 'ml_image_impl.dart';
import 'ml_object_impl.dart';

final class MlDetectorImpl implements MlDetector {
  final List<MlObjectType> types;

  MlDetectorImpl.internal(this.types);

  @override
  Future<List<MlObject>> detect(MlImage image) async {
    final objects = <MlObject>[];
    final imageSize = await image.inputImage.getSize();
    final formats = types.map((e) => e.formatOrNull).nonNulls.toList();
    if (formats.isNotEmpty) {
      final options = await BarcodeScannerOptions$Builder()
          .setBarcodeFormats(formats)
          .then((e) => e.build());
      final detector = BarcodeScanner.options(options);
      final codeObjects = await detector
          .process(image.inputImage)
          .then(
            (e) =>
                e.map((e1) => e1.mlCodeObject(imageSize: imageSize)).toList(),
          );
      objects.addAll(codeObjects);
    }
    if (types.contains(MlObjectType.face)) {
      final options = await FaceDetectorOptions$Builder().build();
      final detector = FaceDetector.options(options);
      final faceObjects = await detector
          .process(image.inputImage)
          .then(
            (e) =>
                e.map((e1) => e1.mlFaceObject(imageSize: imageSize)).toList(),
          );
      objects.addAll(faceObjects);
    }
    return objects;
  }
}

final class MlDetectorChannelImpl extends MlDetectorChannel {
  @override
  MlDetector create({List<MlObjectType>? types}) {
    types ??= MlObjectType.values;
    return MlDetectorImpl.internal(types);
  }
}
