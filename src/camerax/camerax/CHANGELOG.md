## 1.3.3

* On Android, remove the unused ML Kit dependencies (`image-labeling`, `object-detection`, `pose-detection`, `segmentation-selfie`, `text-recognition`) to reduce the installed size. Only barcode scanning and face detection are currently implemented.

## 1.3.2

* On Android, use `implementation` instead of `api` for `kotlinx-coroutines-play-services` and `kotlinx-coroutines-guava`, since they are only used internally and should not leak into consumer builds.

## 1.3.1

* Migrate the plugin to the `invictus-dart/packages` monorepo.
* Replace the `vision` and `visionx` modules with the redesigned `ml` module: `MlAnalyzer`, `MlDetector`, `MlImage` and `MlObject`.
* Update the minimum supported SDK version to Flutter 3.44 / Dart 3.12.
* Migrate the example to the standalone `material_ui` package.

## 1.2.2

* fvm use 3.38.10
* Hide `PreviewView` when camera is closed

## 1.2.1

* Add `tlhc`, `implementationMode`, `scaleType`, `screenFlashOverlayColor` to `PreviewWidget`.

## 1.2.0

* Add more camera2 apis.
* Remove PermissionManager api.
* Use builder classes instead of factory methods.
* Use LiveData instead of `get`, `observe`, `removeObserver` methods.

## 1.1.1

* Android: Fix the ANR crash caused by PermissionManager.requestPermissions.
* iOS: Fix PreviewView is stretched when using front camera on iPhone 17 Pro.
* iOS: Fix incorrect PlatformViewLink with UiKitView.

## 1.1.0

* fvm use 3.35.7
* Make avfoundation.AVMetadataObjects async methods to sync properties.
* Add ml.Detector#process method.
* Add vision APIs.
* Add visionx APIs.
* Migrate flutter thread model changes.

## 1.0.2

* Add `RotationProvider` API.
* Add vision APIs.
* Android: No longer support `AVAnalyzer`, use `VisionAnalyzer` instead.
* iOS: Migrate to Swift Package Manager.
* iOS: No longer support `MlKitAnalyzer`, use `VisionAnalyzer` instead.

## 1.0.1

* iOS: Fix UnimplementedError when create SurfaceOrientedMeteringPointFactory and FocusMeteringAction.
* iOS: Fix videoPreviewLayer is nil when setImageAnalyzer called before bind.
* iOS: Fix issue when set setImageAnalysisResolutionSelector.
* iOS: Fix TypeError when calling getCameraInfo & getCameraControl.

## 1.0.0

* Add avfoundation APIs.
* Add camera2 APIs.
* Add common APIs.
* Add core APIs.
* Add ml APIs.
* Add video APIs.
* Add view APIs.