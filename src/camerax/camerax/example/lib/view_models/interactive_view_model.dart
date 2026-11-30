import 'package:camerax/camerax.dart';
import 'package:clover/clover.dart';
import 'package:logging/logging.dart';

Logger get _logger => Logger('InteractiveViewModel');

class InteractiveViewModel extends ViewModel {
  final Uri uri;
  final MlDetector _detector;

  List<MlObject> _objects;
  List<MlObject> get objects => _objects;

  InteractiveViewModel(this.uri) : _detector = MlDetector(), _objects = [];

  Future<void> detect() async {
    final image = MlImage.uri(uri);
    _objects = await _detector.detect(image);
    _logger.info('detect completed');
    for (var object in objects) {
      _logger.info('${object.type}: ${object.bounds}');
    }
    notifyListeners();
  }
}
