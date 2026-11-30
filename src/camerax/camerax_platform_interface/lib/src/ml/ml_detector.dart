import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'ml_image.dart';
import 'ml_object.dart';

abstract interface class MlDetector {
  factory MlDetector({List<MlObjectType>? types}) =>
      MlDetectorChannel.instance.create(types: types);

  Future<List<MlObject>> detect(MlImage image);
}

abstract base class MlDetectorChannel extends PlatformInterface {
  MlDetectorChannel() : super(token: _token);

  static final _token = Object();

  static MlDetectorChannel? _instance;

  static MlDetectorChannel get instance =>
      ArgumentError.checkNotNull(_instance, 'instance');

  static set instance(MlDetectorChannel instance) {
    PlatformInterface.verify(instance, _token);
    _instance = instance;
  }

  MlDetector create({List<MlObjectType>? types});
}
