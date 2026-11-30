import 'dart:async';

import 'package:camerax_ios/camerax_ios.dart';
import 'package:clover/clover.dart';

class InteractiveViewModel extends ViewModel {
  final Uri uri;
  final VNImageRequestHandler _handler;

  List<VNDetectedObjectObservation> _observations;
  List<VNDetectedObjectObservation> get observations => _observations;

  InteractiveViewModel(this.uri)
    : _handler = VNImageRequestHandler.uri(uri),
      _observations = [];

  Future<void> detect() async {
    final barcodesCompleter = Completer<List<VNBarcodeObservation>>();
    final facesCompleter = Completer<List<VNFaceObservation>>();
    final requests = [
      VNDetectBarcodesRequest(
        completionHandler: (request, error) async {
          if (error == null) {
            final objects = await request.getResults().then(
              (e) => e?.whereType<VNBarcodeObservation>().toList(),
            );
            barcodesCompleter.complete(objects ?? []);
          } else {
            barcodesCompleter.completeError(error);
          }
        },
      ),
      VNDetectFaceRectanglesRequest(
        completionHandler: (request, error) async {
          if (error == null) {
            final objects = await request.getResults().then(
              (e) => e?.whereType<VNFaceObservation>().toList(),
            );
            facesCompleter.complete(objects ?? []);
          } else {
            facesCompleter.completeError(error);
          }
        },
      ),
    ];
    await _handler.perform(requests);
    final observations = await Future.wait([
      barcodesCompleter.future,
      facesCompleter.future,
    ]);
    _observations = observations.expand((e) => e).toList();
    notifyListeners();
  }
}
