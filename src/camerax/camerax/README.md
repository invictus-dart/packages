# camerax

[![pub package](https://img.shields.io/pub/v/camerax.svg)](https://pub.dev/packages/camerax)

A Flutter plugin for controlling device cameras, capturing photos and videos,
and analyzing camera streams, built around an API that mirrors the AndroidX
[CameraX](https://developer.android.com/training/camerax) architecture on both
major mobile platforms: CameraX itself on Android, and a CameraX-style API over
AVFoundation on iOS. If you already know CameraX, you already know this plugin.

## Features

* **Camera control** — open/close cameras, take pictures, record videos,
  zoom, tap-to-focus and torch control through `CameraController`.
* **Live preview** — `PreviewWidget` renders the camera preview as a platform
  view, with implementation mode, scale type and screen-flash options.
* **Image analysis** — analyze camera frames with the built-in `MlAnalyzer`
  (barcode, face and object detection backed by ML Kit on Android and
  AVFoundation/Vision on iOS), or plug in a custom `ImageAnalysisAnalyzer`.
* **Platform interop** — the underlying platform APIs stay reachable:
  `camera2` and `mlkit` in [`camerax_android`](../camerax_android/),
  `avfoundation` and `vision` in [`camerax_ios`](../camerax_ios/).

## Installation

```sh
flutter pub add camerax
```

## Platform setup

### Android

* `minSdk` 24 or higher (CameraX 1.6.1 requires it and so does this plugin).
* The example runs on physical devices and emulators with Android 11 or
  higher; CameraX does not work on emulators with Android 10 or lower.

### iOS

* Minimum deployment target of iOS 15.0.
* Add camera and microphone usage descriptions to `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>your usage description here</string>
<key>NSMicrophoneUsageDescription</key>
<string>your usage description here</string>
```

## Requirements

Flutter 3.44 / Dart 3.12 or newer. The Android implementation builds with
AGP 9 and [built-in Kotlin](https://docs.flutter.dev/release/breaking-changes/migrate-to-built-in-kotlin/for-plugin-authors),
and the examples use the standalone
[`material_ui`](https://pub.dev/packages/material_ui) and
[`cupertino_ui`](https://pub.dev/packages/cupertino_ui) packages.

## Examples

The [`example`](example/) directory contains a cross-platform example. Each
platform implementation package also ships its own example with
platform-specific features:
[`camerax_android/example`](../camerax_android/example/) and
[`camerax_ios/example`](../camerax_ios/example/).

## Issues

Please file bugs and feature requests in the
[issue tracker](https://github.com/invictus-dart/packages/issues).
