# camerax_android

[![pub package](https://img.shields.io/pub/v/camerax_android.svg)](https://pub.dev/packages/camerax_android)

Android implementation of the [camerax](https://pub.dev/packages/camerax)
plugin, built directly on the AndroidX
[CameraX](https://developer.android.com/training/camerax) 1.6.1 libraries.

It is selected automatically by `camerax` on Android, but can also be used
directly for Android-specific interop:

* `api/camera2` — Camera2 interop: `Camera2CameraControl`, `Camera2CameraInfo`
  and `CaptureRequestOptions`.
* `api/mlkit` — ML Kit types used by the `ml` implementation, such as barcode
  and face detectors.

## Requirements

* `minSdk` 24 or higher.
* Built with AGP 9 and
  [built-in Kotlin](https://docs.flutter.dev/release/breaking-changes/migrate-to-built-in-kotlin/for-plugin-authors)
  (Kotlin Gradle Plugin is no longer applied).

The Pigeon bindings are regenerated with
`dart run pigeon --input tool/pigeon.dart`. See the
[example](example/) app for a complete usage sample.
