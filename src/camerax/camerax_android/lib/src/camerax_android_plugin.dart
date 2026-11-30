import 'package:camerax_platform_interface/camerax_platform_interface.dart';

import 'api.dart';
import 'impl.dart';

abstract final class CameraXAndroidPlugin {
  static void registerWith() {
    // camera2.interop
    Camera2CameraControlChannel.instance = Camera2CameraControlChannelImpl();
    Camera2CameraInfoChannel.instance = Camera2CameraInfoChannelImpl();
    Camera2InteropChannel.instance = Camera2InteropChannelImpl();
    CaptureRequestOptionsChannel.instance = CaptureRequestOptionsChannelImpl();
    // camera2
    CameraCaptureSessionChannel.instance = CameraCaptureSessionChannelImpl();
    CameraCharacteristicsChannel.instance = CameraCharacteristicsChannelImpl();
    CaptureRequestChannel.instance = CaptureRequestChannelImpl();
    CaptureResultChannel.instance = CaptureResultChannelImpl();
    // common
    ConsumerChannel.instance = ConsumerChannelImpl();
    LocationChannel.instance = LocationChannelImpl();
    ObserverChannel.instance = ObserverChannelImpl();
    // core.resolution_selector
    AspectRatioStrategyChannel.instance = AspectRatioStrategyChannelImpl();
    ResolutionFilterChannel.instance = ResolutionFilterChannelImpl();
    ResolutionSelectorChannel.instance = ResolutionSelectorChannelImpl();
    ResolutionStrategyChannel.instance = ResolutionStrategyChannelImpl();
    // core
    CameraInfoChannel.instance = CameraInfoChannelImpl();
    CameraSelectorChannel.instance = CameraSelectorChannelImpl();
    DynamicRangeChannel.instance = DynamicRangeChannelImpl();
    FocusMeteringActionChannel.instance = FocusMeteringActionChannelImpl();
    ImageAnalysisChannel.instance = ImageAnalysisChannelImpl();
    ImageCaptureChannel.instance = ImageCaptureChannelImpl();
    MeteringPointFactoryChannel.instance = MeteringPointFactoryChannelImpl();
    SurfaceOrientedMeteringPointFactoryChannel.instance =
        SurfaceOrientedMeteringPointFactoryChannelImpl();
    // ml
    MlAnalyzerChannel.instance = MlAnalyzerChannelImpl();
    MlDetectorChannel.instance = MlDetectorChannelImpl();
    MlImageChannel.instance = MlImageChannelImpl();
    // mlkit.barcode
    BarcodeScannerOptionsChannel.instance = BarcodeScannerOptionsChannelImpl();
    BarcodeScannerChannel.instance = BarcodeScannerChannelImpl();
    ZoomSuggestionOptionsChannel.instance = ZoomSuggestionOptionsChannelImpl();
    // mlkit.common
    InputImageChannel.instance = InputImageChannelImpl();
    // mlkit.face
    FaceDetectorOptionsChannel.instance = FaceDetectorOptionsChannelImpl();
    FaceDetectorChannel.instance = FaceDetectorChannelImpl();
    // mlkit
    MlKitAnalyzerChannel.instance = MlKitAnalyzerChannelImpl();
    // video
    FallbackStrategyChannel.instance = FallbackStrategyChannelImpl();
    FileOutputOptionsChannel.instance = FileOutputOptionsChannelImpl();
    QualityChannel.instance = QualityChannelImpl();
    QualitySelectorChannel.instance = QualitySelectorChannelImpl();
    // view
    AudioConfigChannel.instance = AudioConfigChannelImpl();
    CameraControllerChannel.instance = CameraControllerChannelImpl();
    PreviewViewChannel.instance = PreviewViewChannelImpl();
    RotationProviderChannel.instance = RotationProviderChannelImpl();
  }
}
