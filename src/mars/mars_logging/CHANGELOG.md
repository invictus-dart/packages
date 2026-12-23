## 1.0.2

- Bump version.

## 1.0.1

- Version alignment with `mars 1.0.1` (build-hook logging and warning
  suppression in the native library). No API changes.

## 1.0.0

- `Xlog.onRecord`: forwards `package:logging` records to the Mars XLog logger.
  `loggerName` becomes the xlog tag, levels map
  FINE/FINER/FINEST → verbose, CONFIG → debug, INFO → info, WARNING → warn,
  SEVERE → error, SHOUT → fatal, and `error`/`stackTrace` are appended to the
  message.
- The Mars API is not re-exported — import `package:mars` alongside this
  package.
