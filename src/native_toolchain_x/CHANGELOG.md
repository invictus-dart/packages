## 1.0.0

- `CBuilder`, `CLinker`, `CLibrary`, and C toolchain discovery, with the same
  API as `native_toolchain_c` `0.19.6` — existing build hooks only need to
  change their imports.
- `CMakeBuilder`: configures, builds, and installs a CMake project for the
  target OS, architecture, SDK version, and NDK API level, with optional
  extra `-D` variables. Uses the default generator except when cross-compiling
  for Android from a Windows host, where Ninja is required.
- `DownloadBuilder.tgz`: downloads a release archive, verifies its SHA-256
  digest, and extracts it into the shared build directory. Archives are
  extracted to a `.tmp` file and renamed on success, so a present archive is
  always complete and is reused instead of downloaded again.
- `RepositoryBuilder.git`: checks out a refspec into the shared build
  directory, so sources are reused across builds.
- `Tools`: resolves the external build tools used by the builders
  (`cmake`, `make`, `jom`, `tar`, `git`, `perl`, `nasm`) through the same tool
  resolver machinery as the compilers.
- `ToolExt.resolveOrNull`: returns `null` instead of throwing when a tool is
  missing, so callers can report a targeted error.
- `HookInputUserDefinesExt.getValue` for reading typed `user_defines`.
- Optional `encoding` on `runProcess`; MSVC output is pinned to UTF-8 so
  diagnostics decode correctly on non-UTF-8 code pages.
- `CBuilder`/`CLinker` no longer report files inside the hook output directory
  as dependencies, so hooks that install third-party artifacts (e.g. the
  OpenSSL and zstd headers) reuse the hook cache instead of failing with
  `File modified during build. Build must be rerun.`
- `CppSharedBuilder` bundles `libc++_shared.so` for Android using a
  platform-triple table for the NDK sysroot path, fixing armeabi-v7a builds.
