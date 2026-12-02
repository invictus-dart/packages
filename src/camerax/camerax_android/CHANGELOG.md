## 1.3.3

* Remove the unused ML Kit dependencies (`image-labeling`, `object-detection`, `pose-detection`, `segmentation-selfie`, `text-recognition`) to reduce the installed size. Only barcode scanning and face detection are currently implemented.

## 1.3.2

* Use `implementation` instead of `api` for `kotlinx-coroutines-play-services` and `kotlinx-coroutines-guava`, since they are only used internally and should not leak into consumer builds.

## 1.3.1

* Add the `camera2` and `mlkit` API layers moved from the platform interface.
* Implement the new `ml` module on top of ML Kit.
* Migrate the Android build scripts to the Gradle Kotlin DSL.
* Regenerate the Pigeon bindings as `CameraX.g.kt` and `camerax.g.dart`.
* Migrate to AGP 9 built-in Kotlin and the new Kotlin `compilerOptions` DSL.
* Expose the CameraX dependencies with `api` instead of `implementation` so the CameraX types are visible to consumers.
* Declare the `meta` dependency used by the generated Pigeon sources.
* Migrate the example to the standalone `material_ui` package.
* Update the minimum supported SDK version to Flutter 3.44 / Dart 3.12.
* Add a platform-specific example app.

## 1.2.2

* fvm use 3.38.10
* Update CameraX version to 1.6.1
* Add `View` impl
* Add `PreviewView#getPreviewStreamState` impl

## 1.2.1

* Impl `tlhc` of `WidgetAdapter.build`.
* Impl `setImplementationMode`, `setScaleType`, `setScreenFlashOverlayColor` of `PreviewView`.

## 1.2.0

* Add more camera2 impls.
* Remove PermissionManager impl.
* Use builder classes instead of factory methods.
* Use LiveData instead of `get`, `observe`, `removeObserver` methods.

## 1.1.1

* Fix the ANR crash caused by PermissionManager.requestPermissions.

## 1.1.0

* fvm use 3.35.7
* Add ml.Detector#process method.
* Add visionx APIs.
* Migrate flutter thread model changes.

## 1.0.2

* Add `RotationProvider` API.
* Add vision APIs.
* No longer support `AVAnalyzer`, use `VisionAnalyzer` instead.

## 1.0.1

* Bump version.

## 1.0.0

* Add avfoundation APIs.
* Add camera2 APIs.
* Add common APIs.
* Add core APIs.
* Add ml APIs.
* Add video APIs.
* Add view APIs.