import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';

abstract base class MlObjectAVImpl implements MlObject {
  AVMetadataObject get object;

  @override
  MlObjectType get type =>
      ArgumentError.checkNotNull(object.type.mlObjectTypeOrNull, 'type');

  @override
  Rect<double> get bounds => object.bounds;
}

abstract base class MlObjectVNImpl implements MlObject {
  VNDetectedObjectObservation get observation;

  @override
  Rect<double> get bounds => observation.boundingBox.mlRect;
}

final class MlCodeObjectAVImpl extends MlObjectAVImpl implements MlCodeObject {
  @override
  final AVMetadataMachineReadableCodeObject object;

  MlCodeObjectAVImpl.internal(this.object);

  @override
  List<Point<double>> get corners => object.corners;

  @override
  String? get value => object.stringValue;
}

final class MlCodeObjectVNImpl extends MlObjectVNImpl implements MlCodeObject {
  @override
  final VNBarcodeObservation observation;

  MlCodeObjectVNImpl.internal(this.observation);

  @override
  List<Point<double>> get corners => [
    observation.topLeft.mlPoint,
    observation.topRight.mlPoint,
    observation.bottomRight.mlPoint,
    observation.bottomLeft.mlPoint,
  ];

  @override
  MlObjectType get type => ArgumentError.checkNotNull(
    observation.symbology.mlObjectTypeOrNull,
    'symbology',
  );

  @override
  String? get value => observation.payloadStringValue;
}

final class MlFaceObjectAVImpl extends MlObjectAVImpl implements MlFaceObject {
  @override
  final AVMetadataFaceObject object;

  MlFaceObjectAVImpl.internal(this.object);

  @override
  int? get id => object.faceID;

  @override
  double? get pitch => null;

  @override
  double? get roll => object.hasRollAngle ? object.rollAngle : null;

  @override
  double? get yaw => object.hasYawAngle ? object.yawAngle : null;
}

final class MlFaceObjectVNImpl extends MlObjectVNImpl implements MlFaceObject {
  @override
  final VNFaceObservation observation;

  MlFaceObjectVNImpl.internal(this.observation);

  @override
  int? get id => null;

  @override
  double? get pitch => observation.pitch;

  @override
  double? get roll => observation.roll;

  @override
  MlObjectType get type => MlObjectType.face;

  @override
  double? get yaw => observation.yaw;
}

extension MlObjectTypeX on MlObjectType {
  AVMetadataObjectType get avMetadataObjectType {
    switch (this) {
      case MlObjectType.codabar:
        return AVMetadataObjectType.codabar;
      case MlObjectType.code39:
        return AVMetadataObjectType.code39;
      // case VisionObjectType.code39Mod43:
      // return AVMetadataObjectTypeApi.code39Mod43;
      case MlObjectType.code93:
        return AVMetadataObjectType.code93;
      case MlObjectType.code128:
        return AVMetadataObjectType.code128;
      case MlObjectType.ean8:
        return AVMetadataObjectType.ean8;
      case MlObjectType.ean13:
        return AVMetadataObjectType.ean13;
      // case VisionObjectType.gs1DataBar:
      // return AVMetadataObjectTypeApi.gs1DataBar;
      // case VisionObjectType.gs1DataBarExpanded:
      // return AVMetadataObjectTypeApi.gs1DataBarExpanded;
      // case VisionObjectType.gs1DataBarLimited:
      // return AVMetadataObjectTypeApi.gs1DataBarLimited;
      // case VisionObjectType.interleaved2of5:
      // return AVMetadataObjectTypeApi.interleaved2of5;
      case MlObjectType.itf14:
        return AVMetadataObjectType.itf14;
      case MlObjectType.upce:
        return AVMetadataObjectType.upce;
      case MlObjectType.aztec:
        return AVMetadataObjectType.aztec;
      case MlObjectType.dataMatrix:
        return AVMetadataObjectType.dataMatrix;
      // case VisionObjectType.microPDF417:
      // return AVMetadataObjectTypeApi.microPDF417;
      // case VisionObjectType.microQR:
      // return AVMetadataObjectTypeApi.microQR;
      case MlObjectType.pdf417:
        return AVMetadataObjectType.pdf417;
      case MlObjectType.qr:
        return AVMetadataObjectType.qr;
      // case VisionObjectType.humanBody:
      // return AVMetadataObjectTypeApi.humanBody;
      // case VisionObjectType.humanFullBody:
      // return AVMetadataObjectTypeApi.humanFullBody;
      // case VisionObjectType.dogBody:
      // return AVMetadataObjectTypeApi.dogBody;
      // case VisionObjectType.catBody:
      // return AVMetadataObjectTypeApi.catBody;
      case MlObjectType.face:
        return AVMetadataObjectType.face;
      // case VisionObjectType.salientObject:
      // return AVMetadataObjectTypeApi.salientObject;
    }
  }

  VNBarcodeSymbology? get vnBarcodeSymbologyOrNull {
    switch (this) {
      case MlObjectType.codabar:
        return VNBarcodeSymbology.codabar;
      case MlObjectType.code39:
        return VNBarcodeSymbology.code39;
      case MlObjectType.code93:
        return VNBarcodeSymbology.code93;
      case MlObjectType.code128:
        return VNBarcodeSymbology.code128;
      case MlObjectType.ean8:
        return VNBarcodeSymbology.ean8;
      case MlObjectType.ean13:
        return VNBarcodeSymbology.ean13;
      case MlObjectType.itf14:
        return VNBarcodeSymbology.itf14;
      case MlObjectType.upce:
        return VNBarcodeSymbology.upce;
      case MlObjectType.aztec:
        return VNBarcodeSymbology.aztec;
      case MlObjectType.dataMatrix:
        return VNBarcodeSymbology.dataMatrix;
      case MlObjectType.pdf417:
        return VNBarcodeSymbology.pdf417;
      case MlObjectType.qr:
        return VNBarcodeSymbology.qr;
      case MlObjectType.face:
        return null;
    }
  }
}

extension Ml$DoublePointX on Point<double> {
  Point<double> get mlPoint {
    // Vision/CoreML 的坐标原点在图像的左下角
    final x = this.x;
    final y = 1.0 - this.y;
    return Point(x, y);
  }
}

extension Ml$DoubleRectX on Rect<double> {
  Rect<double> get mlRect {
    // Vision/CoreML 的坐标原点在图像的左下角
    final left = this.left;
    final top = 1.0 - this.top;
    final right = this.right;
    final bottom = 1.0 - this.bottom;
    return Rect(left, top, right, bottom);
  }
}

extension Ml$AVMetadataObjectX on AVMetadataObject {
  MlObject? get mlObjectOrNull {
    final object = this;
    if (object is AVMetadataMachineReadableCodeObject) {
      return MlCodeObjectAVImpl.internal(object);
    }
    if (object is AVMetadataFaceObject) {
      return MlFaceObjectAVImpl.internal(object);
    }
    return null;
  }
}

extension Ml$AVMetadataObjectTypeX on AVMetadataObjectType {
  MlObjectType? get mlObjectTypeOrNull {
    switch (this) {
      case AVMetadataObjectType.codabar:
        return MlObjectType.codabar;
      case AVMetadataObjectType.code39:
        return MlObjectType.code39;
      case AVMetadataObjectType.code39Mod43:
        return null;
      case AVMetadataObjectType.code93:
        return MlObjectType.code93;
      case AVMetadataObjectType.code128:
        return MlObjectType.code128;
      case AVMetadataObjectType.ean8:
        return MlObjectType.ean8;
      case AVMetadataObjectType.ean13:
        return MlObjectType.ean13;
      case AVMetadataObjectType.gs1DataBar:
      // return VisionObjectType.gs1DataBar;
      case AVMetadataObjectType.gs1DataBarExpanded:
      // return VisionObjectType.gs1DataBarExpanded;
      case AVMetadataObjectType.gs1DataBarLimited:
      // return VisionObjectType.gs1DataBarLimited;
      case AVMetadataObjectType.interleaved2of5:
        // return VisionObjectType.interleaved2of5;
        return null;
      case AVMetadataObjectType.itf14:
        return MlObjectType.itf14;
      case AVMetadataObjectType.upce:
        return MlObjectType.upce;
      case AVMetadataObjectType.aztec:
        return MlObjectType.aztec;
      case AVMetadataObjectType.dataMatrix:
        return MlObjectType.dataMatrix;
      case AVMetadataObjectType.microPDF417:
      // return VisionObjectType.microPDF417;
      case AVMetadataObjectType.microQR:
        // return VisionObjectType.microQR;
        return null;
      case AVMetadataObjectType.pdf417:
        return MlObjectType.pdf417;
      case AVMetadataObjectType.qr:
        return MlObjectType.qr;
      case AVMetadataObjectType.humanBody:
      // return VisionObjectType.humanBody;
      case AVMetadataObjectType.humanFullBody:
      // return VisionObjectType.humanFullBody;
      case AVMetadataObjectType.dogHead:
      // return VisionObjectType.dogHead;
      case AVMetadataObjectType.dogBody:
      // return VisionObjectType.dogBody;
      case AVMetadataObjectType.catHead:
      // return VisionObjectType.catHead;
      case AVMetadataObjectType.catBody:
        // return VisionObjectType.catBody;
        return null;
      case AVMetadataObjectType.face:
        return MlObjectType.face;
      case AVMetadataObjectType.salientObject:
        // return VisionObjectType.salientObject;
        return null;
    }
  }
}

extension Ml$VNObservationX on VNObservation {
  MlObject? get mlObjectOrNull {
    final observation = this;
    if (observation is VNBarcodeObservation) {
      return MlCodeObjectVNImpl.internal(observation);
    }
    if (observation is VNFaceObservation) {
      return MlFaceObjectVNImpl.internal(observation);
    }
    return null;
  }
}

extension Ml$VNBarcodeSymbologyX on VNBarcodeSymbology {
  MlObjectType? get mlObjectTypeOrNull {
    switch (this) {
      case VNBarcodeSymbology.aztec:
        return MlObjectType.aztec;
      case VNBarcodeSymbology.codabar:
        return MlObjectType.codabar;
      case VNBarcodeSymbology.code39:
        return MlObjectType.code39;
      // case VNBarcodeSymbology.code39Checksum:
      //   return VisionObjectType.code39Checksum;
      // case VNBarcodeSymbology.code39FullASCII:
      //   return VisionObjectType.code39FullASCII;
      // case VNBarcodeSymbology.code39FullASCIIChecksum:
      //   return VisionObjectType.code39FullASCIIChecksum;
      case VNBarcodeSymbology.code93:
        return MlObjectType.code93;
      // case VNBarcodeSymbology.code93i:
      //   return VisionObjectType.code93i;
      case VNBarcodeSymbology.code128:
        return MlObjectType.code128;
      case VNBarcodeSymbology.dataMatrix:
        return MlObjectType.dataMatrix;
      case VNBarcodeSymbology.ean8:
        return MlObjectType.ean8;
      case VNBarcodeSymbology.ean13:
        return MlObjectType.ean13;
      // case VNBarcodeSymbology.gs1DataBar:
      //   return VisionObjectType.gs1DataBar;
      // case VNBarcodeSymbology.gs1DataBarExpanded:
      //   return VisionObjectType.gs1DataBarExpanded;
      // case VNBarcodeSymbology.gs1DataBarLimited:
      //   return VisionObjectType.gs1DataBarLimited;
      // case VNBarcodeSymbology.i2of5:
      //   return VisionObjectType.i2of5;
      // case VNBarcodeSymbology.i2of5Checksum:
      //   return VisionObjectType.i2of5Checksum;
      case VNBarcodeSymbology.itf14:
        return MlObjectType.itf14;
      // case VNBarcodeSymbology.microPDF417:
      //   return VisionObjectType.microPDF417;
      // case VNBarcodeSymbology.microQR:
      //   return VisionObjectType.microQR;
      // case VNBarcodeSymbology.msiPlessey:
      //   return VisionObjectType.msiPlessey;
      case VNBarcodeSymbology.pdf417:
        return MlObjectType.pdf417;
      case VNBarcodeSymbology.qr:
        return MlObjectType.qr;
      case VNBarcodeSymbology.upce:
        return MlObjectType.upce;
      default:
        return null;
    }
  }
}
