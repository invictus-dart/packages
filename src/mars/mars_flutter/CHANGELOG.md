## 1.0.2

- Rename the organization identifiers to `dev.zeekr`.

## 1.0.1

- Version alignment with `mars 1.0.1`: the build hooks of the underlying
  native library disable compiler warnings and route sub-builder logging
  through the caller's logger. No Flutter-side API changes.

## 1.0.0

- Flutter plugin for Mars. The Dart API is re-exported from `package:mars`, so
  Dart and native code log through the same `xlog` appender instance.
- `XlogView`: decodes a `.xlog` file (with the optional ECDH private key for
  encrypted segments) and renders the plaintext lines.
- Android: binds the stable C ABI of `mars/src/mars.h` with JNA — no Tencent
  Java/JNI wrapper required. `flush`/`decode` run on `Dispatchers.IO`;
  `flushSync`/`decodeSync` block the calling thread.
- iOS/macOS: loads Flutter's bundled `mars.framework` with `dlopen`/`dlsym`;
  loading, symbol resolution, and decoding failures throw `XlogError`.
- Windows/Linux: register the plugin through the standard plugin registrants;
  log through the Dart API (`package:mars`) on those platforms.
- Android release builds pass R8 out of the box: the plugin's consumer
  ProGuard rules `-dontwarn` the four `java.awt` classes JNA references, so
  consuming apps inherit them automatically.
