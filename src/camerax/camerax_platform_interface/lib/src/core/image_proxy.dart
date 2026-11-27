import 'dart:typed_data';
import 'dart:ui' as ui;

import '../common.dart';
import 'image_info.dart';

abstract interface class ImageProxy$PlaneProxy {
  int get pixelStride;
  int get rowStride;
  Uint8List get value;
}

abstract interface class ImageProxy implements AutoCloseable {
  ImageFormat get format;
  int get width;
  int get height;
  ImageInfo get imageInfo;
  List<ImageProxy$PlaneProxy> get planes;

  Future<Rect<int>> getCropRect();
  Future<void> setCropRect(Rect<int>? rect);
  Future<ui.Image> toBitmap();
}
