import '../common.dart';

enum MlObjectType {
  codabar,
  code39,
  // code39Mod43,
  code93,
  code128,
  ean8,
  ean13,
  // gs1DataBar,
  // gs1DataBarExpanded,
  // gs1DataBarLimited,
  // interleaved2of5,
  itf14,
  upce,
  aztec,
  dataMatrix,
  // microPdf417,
  // microQr,
  pdf417,
  qr,
  // humanBody,
  // humanFullBody,
  // dogBody,
  // catBody,
  // catHead,
  // catBody,
  face;

  // salientObject;

  static List<MlObjectType> get barcodes => [
    MlObjectType.codabar,
    MlObjectType.code39,
    // VisionObjectType.code39Mod43,
    MlObjectType.code93,
    MlObjectType.code128,
    MlObjectType.ean8,
    MlObjectType.ean13,
    // VisionObjectType.gs1DataBar,
    // VisionObjectType.gs1DataBarExpanded,
    // VisionObjectType.gs1DataBarLimited,
    // VisionObjectType.interleaved2of5,
    MlObjectType.itf14,
    MlObjectType.upce,
  ];

  static List<MlObjectType> get towDimensionalCodes => [
    MlObjectType.aztec,
    MlObjectType.dataMatrix,
    // VisionObjectType.microPdf417,
    // VisionObjectType.microQr,
    MlObjectType.pdf417,
    MlObjectType.qr,
  ];

  // static List<VisionObjectType> get bodies => [
  //   VisionObjectType.humanBody,
  //   VisionObjectType.humanFullBody,
  //   VisionObjectType.dogBody,
  //   VisionObjectType.catBody,
  //   VisionObjectType.catHead,
  //   VisionObjectType.catBody,
  // ];

  static List<MlObjectType> get faces => [MlObjectType.face];

  // static List<VisionObjectType> get saliency => [
  //   VisionObjectType.salientObject,
  // ];
}

abstract interface class MlObject {
  MlObjectType get type;
  Rect<double> get bounds;
}

abstract interface class MlFaceObject implements MlObject {
  int? get id;
  double? get roll;
  double? get yaw;
  double? get pitch;
}

abstract interface class MlCodeObject implements MlObject {
  List<Point<double>> get corners;
  String? get value;
}
