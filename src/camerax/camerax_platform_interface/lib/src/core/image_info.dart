import 'flash_state.dart';

abstract interface class ImageInfo {
  FlashState get flashState;
  int get rotationDegrees;
  int get timestamp;
}
