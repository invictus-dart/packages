import 'capture_request.dart';

enum CaptureFailure$Reason { error, flushed }

abstract interface class CaptureFailure {
  Future<int> getFrameNumber();
  Future<String?> getPhysicalCameraId();
  Future<CaptureFailure$Reason> getReason();
  Future<CaptureRequest> getRequest();
  Future<int> getSequenceId();
  Future<bool> wasImageCaptured();
}
