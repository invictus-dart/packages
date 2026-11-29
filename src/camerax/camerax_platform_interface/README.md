# camerax_platform_interface

The common platform interface for the
[camerax](https://pub.dev/packages/camerax) plugin.

This package defines the platform contracts — `common`, `core`, `ml`, `video`
and `view` — that platform implementations must support. It is implemented by
[`camerax_android`](https://pub.dev/packages/camerax_android) and
[`camerax_ios`](https://pub.dev/packages/camerax_ios), both of which use
[Pigeon](https://pub.dev/packages/pigeon)-generated messaging defined in each
package's `tool/pigeon.dart`.

## Implementing a new platform

Extend the `*Channel` classes (e.g. `MlAnalyzerChannel`, `CameraControllerChannel`)
with `PlatformInterface` token verification, and register the implementations
from your plugin class. Prefer to depend on
[camerax](https://pub.dev/packages/camerax) directly; this package is mainly
for plugin contributors.
