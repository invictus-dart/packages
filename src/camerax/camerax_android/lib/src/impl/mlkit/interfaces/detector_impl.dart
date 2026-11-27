import '../../../api.dart';
import '../../common.dart';

abstract base class DetectorImpl<T> extends CloseableImpl
    implements Detector<T> {}
