import 'dart:ui' as ui;

import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import '../../api.dart';

abstract base class MlObjectImpl implements MlObject {
  Size<int>? get imageSize;
}

final class MlCodeObjectImpl extends MlObjectImpl implements MlCodeObject {
  final Barcode barcode;
  @override
  final Size<int>? imageSize;

  MlCodeObjectImpl.internal(this.barcode, {required this.imageSize});

  @override
  Rect<double> get bounds => ArgumentError.checkNotNull(
    barcode.boundingBox,
    'boundingBox',
  ).mlRect(imageSize);

  @override
  List<Point<double>> get corners => ArgumentError.checkNotNull(
    barcode.cornerPoints,
    'cornerPoints',
  ).map((e) => e.mlPoint(imageSize)).toList();

  @override
  String? get value => barcode.rawValue;

  @override
  MlObjectType get type =>
      ArgumentError.checkNotNull(barcode.format.mlObjectTypeOrNull, 'format');
}

final class MlFaceObjectImpl extends MlObjectImpl implements MlFaceObject {
  final Face face;
  @override
  final Size<int>? imageSize;

  MlFaceObjectImpl.internal(this.face, {required this.imageSize});

  @override
  Rect<double> get bounds => face.boundingBox.mlRect(imageSize);
  @override
  int get id => ArgumentError.checkNotNull(face.trackingId, 'trackingId');
  @override
  double? get roll => face.headEulerAngleX;
  @override
  MlObjectType get type => MlObjectType.face;
  @override
  double? get yaw => face.headEulerAngleZ;
  @override
  double? get pitch => face.headEulerAngleY;
}

extension MlObjectTypeX on MlObjectType {
  Barcode$Format? get formatOrNull {
    switch (this) {
      case MlObjectType.codabar:
        return Barcode$Format.codabar;
      case MlObjectType.code39:
        return Barcode$Format.code39;
      // case VisionObjectType.code39Mod43:
      //   return null;
      case MlObjectType.code93:
        return Barcode$Format.code93;
      case MlObjectType.code128:
        return Barcode$Format.code128;
      case MlObjectType.ean8:
        return Barcode$Format.ean8;
      case MlObjectType.ean13:
        return Barcode$Format.ean13;
      // case VisionObjectType.gs1DataBar:
      // case VisionObjectType.gs1DataBarExpanded:
      // case VisionObjectType.gs1DataBarLimited:
      // case VisionObjectType.interleaved2of5:
      //   return null;
      case MlObjectType.itf14:
        return Barcode$Format.itf;
      case MlObjectType.upce:
        return Barcode$Format.upcE;
      case MlObjectType.aztec:
        return Barcode$Format.aztec;
      case MlObjectType.dataMatrix:
        return Barcode$Format.dataMatrix;
      // case VisionObjectType.microPDF417:
      // case VisionObjectType.microQR:
      //   return null;
      case MlObjectType.pdf417:
        return Barcode$Format.pdf417;
      case MlObjectType.qr:
        return Barcode$Format.qrCode;
      // case VisionObjectType.humanBody:
      // case VisionObjectType.humanFullBody:
      // case VisionObjectType.dogBody:
      // case VisionObjectType.catBody:
      case MlObjectType.face:
        // case VisionObjectType.salientObject:
        return null;
    }
  }
}

extension Ml$IntPointX on Point<int> {
  Point<double> mlPoint(Size<int>? imageSize) =>
      imageSize == null ? mlUiPoint() : mlNormalizedPoint(imageSize);

  Point<double> mlUiPoint() {
    final ratio = ui.PlatformDispatcher.instance.views.first.devicePixelRatio;
    final x = this.x / ratio;
    final y = this.y / ratio;
    return Point(x, y);
  }

  Point<double> mlNormalizedPoint(Size<int> imageSize) {
    final x = this.x / imageSize.width;
    final y = this.y / imageSize.height;
    return Point(x, y);
  }
}

extension Ml$IntRectX on Rect<int> {
  Rect<double> mlRect(Size<int>? imageSize) =>
      imageSize == null ? mlUiRect() : mlNormalizedRect(imageSize);

  Rect<double> mlUiRect() {
    final ratio = ui.PlatformDispatcher.instance.views.first.devicePixelRatio;
    final left = this.left / ratio;
    final top = this.top / ratio;
    final right = this.right / ratio;
    final bottom = this.bottom / ratio;
    return Rect(left, top, right, bottom);
  }

  Rect<double> mlNormalizedRect(Size<int> imageSize) {
    final width = imageSize.width;
    final height = imageSize.height;
    final left = this.left / width;
    final top = this.top / height;
    final right = this.right / width;
    final bottom = this.bottom / height;
    return Rect(left, top, right, bottom);
  }
}

extension Ml$BarcodeX on Barcode {
  MlCodeObject mlCodeObject({required Size<int>? imageSize}) =>
      MlCodeObjectImpl.internal(this, imageSize: imageSize);
}

extension Ml$Barcode$FormatX on Barcode$Format {
  MlObjectType? get mlObjectTypeOrNull {
    switch (this) {
      case Barcode$Format.unknown:
      case Barcode$Format.all:
        return null;
      case Barcode$Format.code128:
        return MlObjectType.code128;
      case Barcode$Format.code39:
        return MlObjectType.code39;
      case Barcode$Format.code93:
        return MlObjectType.code93;
      case Barcode$Format.codabar:
        return MlObjectType.codabar;
      case Barcode$Format.dataMatrix:
        return MlObjectType.dataMatrix;
      case Barcode$Format.ean13:
        return MlObjectType.ean13;
      case Barcode$Format.ean8:
        return MlObjectType.ean8;
      case Barcode$Format.itf:
        return MlObjectType.itf14;
      case Barcode$Format.qrCode:
        return MlObjectType.qr;
      case Barcode$Format.upcA:
        return null;
      case Barcode$Format.upcE:
        return MlObjectType.upce;
      case Barcode$Format.pdf417:
        return MlObjectType.pdf417;
      case Barcode$Format.aztec:
        return MlObjectType.aztec;
    }
  }
}

extension Ml$FaceX on Face {
  MlFaceObject mlFaceObject({required Size<int>? imageSize}) =>
      MlFaceObjectImpl.internal(this, imageSize: imageSize);
}
