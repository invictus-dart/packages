# camerax_ios

[![pub package](https://img.shields.io/pub/v/camerax_ios.svg)](https://pub.dev/packages/camerax_ios)

iOS implementation of the [camerax](https://pub.dev/packages/camerax) plugin.
It implements the CameraX-style interfaces on top of the AVFoundation
framework and is distributed as a Swift package with a CocoaPods podspec.

It is selected automatically by `camerax` on iOS, but can also be used
directly for iOS-specific interop:

* `api/avfoundation` — AVFoundation capture types (`AVCaptureDevice`,
  `AVCaptureMetadataOutput`-based `AVAnalyzer`, and more).
* `api/vision` — Vision framework types (`VNBarcodeObservation`,
  `VNImageRequestHandler`, and more).

## Requirements

* Minimum deployment target of iOS 15.0.
* Add camera and microphone usage descriptions to your app's `Info.plist`
  (`NSCameraUsageDescription`, `NSMicrophoneUsageDescription`).

The Pigeon bindings are regenerated with
`dart run pigeon --input tool/pigeon.dart`. See the
[example](example/) app for a complete usage sample.
