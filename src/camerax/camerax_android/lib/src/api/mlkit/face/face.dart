import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import 'face_contour.dart';
import 'face_landmark.dart';

abstract interface class Face {
  Rect<int> get boundingBox;
  List<FaceContour> get allContours;
  List<FaceLandmark> get allLandmarks;
  double get headEulerAngleX;
  double get headEulerAngleY;
  double get headEulerAngleZ;
  double? get leftEyeOpenProbability;
  double? get rightEyeOpenProbability;
  double? get smilingProbability;
  int? get trackingId;

  Future<FaceContour?> getContour(FaceContour$Type contourType);
  Future<FaceLandmark?> getLandmark(FaceLandmark$Type landmarkType);
}
