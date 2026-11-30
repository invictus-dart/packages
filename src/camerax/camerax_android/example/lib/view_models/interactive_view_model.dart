import 'package:camerax/camerax.dart';
import 'package:camerax_android/camerax_android.dart';
import 'package:clover/clover.dart';

class InteractiveViewModel extends ViewModel {
  final Uri uri;
  final BarcodeScanner _barcodeScanner;
  final FaceDetector _faceDetector;

  Size<int>? _imageSize;
  Size<int>? get imageSize => _imageSize;

  List<Object> _objects;
  List<Object> get objects => _objects;

  InteractiveViewModel(this.uri)
    : _barcodeScanner = BarcodeScanner(),
      _faceDetector = FaceDetector(),
      _objects = [];

  Future<void> detect() async {
    final image = InputImage.fromFilePath(uri);
    final imageSize = await image.getSize();
    final objects = await Future.wait([
      _barcodeScanner.process(image),
      _faceDetector.process(image),
    ]);
    _imageSize = imageSize;
    _objects = objects.expand((e) => e).toList();
    notifyListeners();
  }
}

extension on InputImage {
  Future<Size<int>> getSize() async {
    final width = await getWidth();
    final height = await getHeight();
    return Size(width, height);
  }
}
