import 'dart:async';

import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';
import 'ml_image_impl.dart';
import 'ml_object_impl.dart';

final class MlDetectorImpl implements MlDetector {
  final List<MlObjectType> types;

  MlDetectorImpl.internal(this.types);

  @override
  Future<List<MlObject>> detect(MlImage image) async {
    final codesCompleter = Completer<List<MlCodeObject>>();
    final facesCompleter = Completer<List<MlFaceObject>>();
    final requests = <VNRequest>[];
    final symbologies = types
        .map((e) => e.vnBarcodeSymbologyOrNull)
        .nonNulls
        .toList();
    if (symbologies.isEmpty) {
      codesCompleter.complete([]);
    } else {
      final request = VNDetectBarcodesRequest(
        completionHandler: (request, error) async {
          if (error == null) {
            final objects = await request.getResults().then(
              (e) => e
                  ?.map((e1) => e1.mlObjectOrNull)
                  .whereType<MlCodeObject>()
                  .toList(),
            );
            codesCompleter.complete(objects ?? []);
          } else {
            codesCompleter.completeError(error);
          }
        },
      );
      await request.setPreferBackgroundProcessing(true);
      await request.setSymbologies(symbologies);
      requests.add(request);
    }
    if (types.contains(MlObjectType.face)) {
      final request = VNDetectFaceRectanglesRequest(
        completionHandler: (request, error) async {
          if (error == null) {
            final objects = await request.getResults().then(
              (e) => e
                  ?.map((e1) => e1.mlObjectOrNull)
                  .whereType<MlFaceObject>()
                  .toList(),
            );
            facesCompleter.complete(objects ?? []);
          } else {
            facesCompleter.completeError(error);
          }
        },
      );
      await request.setPreferBackgroundProcessing(true);
      requests.add(request);
    } else {
      facesCompleter.complete([]);
    }
    await image.handler.perform(requests);
    final objects = await Future.wait([
      codesCompleter.future,
      facesCompleter.future,
    ]);
    return objects.expand((e) => e).toList();
  }
}

final class MlDetectorChannelImpl extends MlDetectorChannel {
  @override
  MlDetector create({List<MlObjectType>? types}) {
    types ??= MlObjectType.values;
    return MlDetectorImpl.internal(types);
  }
}
