import 'dart:io';

import 'package:plugin_platform_interface/plugin_platform_interface.dart';

abstract interface class MlImage {
  factory MlImage.uri(Uri uri) => MlImageChannel.instance.createWithUri(uri);

  factory MlImage.file(File file) =>
      MlImageChannel.instance.createWithFile(file);
}

abstract base class MlImageChannel extends PlatformInterface {
  MlImageChannel() : super(token: _token);

  static final _token = Object();

  static MlImageChannel? _instance;

  static MlImageChannel get instance =>
      ArgumentError.checkNotNull(_instance, 'instance');

  static set instance(MlImageChannel instance) {
    PlatformInterface.verify(instance, _token);
    _instance = instance;
  }

  MlImage createWithUri(Uri uri);
  MlImage createWithFile(File file);
}
