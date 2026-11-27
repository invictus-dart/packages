import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import '../common.dart';
import '../core.dart';
import 'ml_object.dart';

abstract interface class MlAnalyzer$Result {
  List<MlObject> get objects;
}

abstract interface class MlAnalyzer implements ImageAnalysis$Analyzer {
  factory MlAnalyzer({
    List<MlObjectType>? types,
    required Consumer<MlAnalyzer$Result> consumer,
  }) => MlAnalyzerChannel.instance.create(types: types, consumer: consumer);
}

abstract base class MlAnalyzerChannel extends PlatformInterface {
  MlAnalyzerChannel() : super(token: _token);

  static final _token = Object();

  static MlAnalyzerChannel? _instance;

  static MlAnalyzerChannel get instance =>
      ArgumentError.checkNotNull(_instance, 'instance');

  static set instance(MlAnalyzerChannel instance) {
    PlatformInterface.verify(instance, _token);
    _instance = instance;
  }

  MlAnalyzer create({
    List<MlObjectType>? types,
    required Consumer<MlAnalyzer$Result> consumer,
  });
}
