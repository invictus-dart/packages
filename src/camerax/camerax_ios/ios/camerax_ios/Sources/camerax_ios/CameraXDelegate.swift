//
//  CameraXDelegate.swift
//  camerax_ios
//
//  Created by 闫守旺 on 2025/5/16.
//

import Foundation

class CameraXDelegate: CameraXPigeonProxyApiDelegate {
    func pigeonApiVNDetectFaceRectanglesRequestProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNDetectFaceRectanglesRequestProxyApi {
        let delegate = VNDetectFaceRectanglesRequestDelegate()
        return PigeonApiVNDetectFaceRectanglesRequestProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNFaceLandmarkRegionProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNFaceLandmarkRegionProxyApi {
        let delegate = VNFaceLandmarkRegionDelegate()
        return PigeonApiVNFaceLandmarkRegionProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNFaceLandmarkRegion2DProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNFaceLandmarkRegion2DProxyApi {
        let delegate = VNFaceLandmarkRegion2DDelegate()
        return PigeonApiVNFaceLandmarkRegion2DProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNFaceLandmarksProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNFaceLandmarksProxyApi {
        let delegate = VNFaceLandmarksDelegate()
        return PigeonApiVNFaceLandmarksProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNFaceLandmarks2DProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNFaceLandmarks2DProxyApi {
        let delegate = VNFaceLandmarks2DDelegate()
        return PigeonApiVNFaceLandmarks2DProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNFaceObservationProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNFaceObservationProxyApi {
        let delegate = VNFaceObservationDelegate()
        return PigeonApiVNFaceObservationProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNImageRequestHandlerProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNImageRequestHandlerProxyApi {
        let delegate = VNImageRequestHandlerDelegate()
        return PigeonApiVNImageRequestHandlerProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNRequestProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNRequestProxyApi {
        let delegate = VNRequestDelegate()
        return PigeonApiVNRequestProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNImageBasedRequestProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNImageBasedRequestProxyApi {
        let delegate = VNImageBasedRequestDelegate()
        return PigeonApiVNImageBasedRequestProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNObservationProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNObservationProxyApi {
        let delegate = VNObservationDelegate()
        return PigeonApiVNObservationProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNDetectedObjectObservationProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNDetectedObjectObservationProxyApi {
        let delegate = VNDetectedObjectObservationDelegate()
        return PigeonApiVNDetectedObjectObservationProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNRectangleObservationProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNRectangleObservationProxyApi {
        let delegate = VNRectangleObservationDelegate()
        return PigeonApiVNRectangleObservationProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNDetectBarcodesRequestProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNDetectBarcodesRequestProxyApi {
        let delegate = VNDetectBarcodesRequestDelegate()
        return PigeonApiVNDetectBarcodesRequestProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVNBarcodeObservationProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVNBarcodeObservationProxyApi {
        let delegate = VNBarcodeObservationDelegate()
        return PigeonApiVNBarcodeObservationProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAVMetadataObjectProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAVMetadataObjectProxyApi {
        let delegate = AVMetadataObjectDelegate()
        return PigeonApiAVMetadataObjectProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAVMetadataBodyObjectProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAVMetadataBodyObjectProxyApi {
        let delegate = AVMetadataBodyObjectDelegate()
        return PigeonApiAVMetadataBodyObjectProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiImageProxyConsumerProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiImageProxyConsumerProxyApi {
        let delegate = ImageProxyConsumerDelegate()
        return PigeonApiImageProxyConsumerProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiRotationProviderListenerProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiRotationProviderListenerProxyApi {
        let delegate = RotationProviderDelegate.ListenerDelegate()
        return PigeonApiRotationProviderListenerProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiRotationProviderProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiRotationProviderProxyApi {
        let delegate = RotationProviderDelegate()
        return PigeonApiRotationProviderProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAutoCloseableProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAutoCloseableProxyApi {
        let delegate = AutoCloseableDelegate()
        return PigeonApiAutoCloseableProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiCLLocationProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiCLLocationProxyApi {
        let delegate = CLLocationDelegate()
        return PigeonApiCLLocationProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiSizeProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiSizeProxyApi {
        let delegate = SizeDelegate()
        return PigeonApiSizeProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiSizeFProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiSizeFProxyApi {
        let delegate = SizeFDelegate()
        return PigeonApiSizeFProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiPointProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiPointProxyApi {
        let delegate = PointDelegate()
        return PigeonApiPointProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiPointFProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiPointFProxyApi {
        let delegate = PointFDelegate()
        return PigeonApiPointFProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiRectProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiRectProxyApi {
        let delegate = RectDelegate()
        return PigeonApiRectProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiRectFProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiRectFProxyApi {
        let delegate = RectFDelegate()
        return PigeonApiRectFProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiUIViewProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiUIViewProxyApi {
        let delegate = UIViewDelegate()
        return PigeonApiUIViewProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiCameraSelectorBuilderProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiCameraSelectorBuilderProxyApi {
        let delegate = CameraSelectorDelegate.BuilderDelegate()
        return PigeonApiCameraSelectorBuilderProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiCameraSelectorProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiCameraSelectorProxyApi {
        let delegate = CameraSelectorDelegate()
        return PigeonApiCameraSelectorProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiCameraStateLiveDataProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiCameraStateLiveDataProxyApi {
        let delegate = CameraStateLiveDataDelegate()
        return PigeonApiCameraStateLiveDataProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiCameraStateObserverProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiCameraStateObserverProxyApi {
        let delegate = CameraStateObserverDelegate()
        return PigeonApiCameraStateObserverProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiTorchStateLiveDataProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiTorchStateLiveDataProxyApi {
        let delegate = TorchStateLiveDataDelegate()
        return PigeonApiTorchStateLiveDataProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiTorchStateObserverProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiTorchStateObserverProxyApi {
        let delegate = TorchStateObserverDelegate()
        return PigeonApiTorchStateObserverProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiZoomStateLiveDataProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiZoomStateLiveDataProxyApi {
        let delegate = ZoomStateLiveDataDelegate()
        return PigeonApiZoomStateLiveDataProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiZoomStateProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiZoomStateProxyApi {
        let delegate = ZoomStateDelegate()
        return PigeonApiZoomStateProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiZoomStateObserverProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiZoomStateObserverProxyApi {
        let delegate = ZoomStateObserverDelegate()
        return PigeonApiZoomStateObserverProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiPreviewViewStreamStateLiveDataProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiPreviewViewStreamStateLiveDataProxyApi {
        let delegate = PreviewViewStreamStateLiveDataDelegate()
        return PigeonApiPreviewViewStreamStateLiveDataProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiPreviewViewStreamStateObserverProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiPreviewViewStreamStateObserverProxyApi {
        let delegate = PreviewViewStreamStateObserverDelegate()
        return PigeonApiPreviewViewStreamStateObserverProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiMeteringPointProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiMeteringPointProxyApi {
        let delegate = MeteringPointDelegate()
        return PigeonApiMeteringPointProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiMeteringPointFactoryProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiMeteringPointFactoryProxyApi {
        let delegate = MeteringPointFactoryDelegate()
        return PigeonApiMeteringPointFactoryProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiSurfaceOrientedMeteringPointFactoryProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiSurfaceOrientedMeteringPointFactoryProxyApi {
        let delegate = SurfaceOrientedMeteringPointFactoryDelegate()
        return PigeonApiSurfaceOrientedMeteringPointFactoryProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiFocusMeteringActionBuilderProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiFocusMeteringActionBuilderProxyApi {
        let delegate = FocusMeteringActionDelegate.BuilderDelegate()
        return PigeonApiFocusMeteringActionBuilderProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiFocusMeteringActionProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiFocusMeteringActionProxyApi {
        let delegate = FocusMeteringActionDelegate()
        return PigeonApiFocusMeteringActionProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiFocusMeteringResultProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiFocusMeteringResultProxyApi {
        let delegate = FocusMeteringResultDelegate()
        return PigeonApiFocusMeteringResultProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiCameraInfoProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiCameraInfoProxyApi {
        let delegate = CameraInfoDelegate()
        return PigeonApiCameraInfoProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiCameraControlProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiCameraControlProxyApi {
        let delegate = CameraControlDelegate()
        return PigeonApiCameraControlProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiResolutionStrategyProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiResolutionStrategyProxyApi {
        let delegate = ResolutionStrategyDelegate()
        return PigeonApiResolutionStrategyProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiResolutionSelectorBuilderProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiResolutionSelectorBuilderProxyApi {
        let delegate = ResolutionSelectorDelegate.BuilderDelegate()
        return PigeonApiResolutionSelectorBuilderProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiResolutionSelectorProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiResolutionSelectorProxyApi {
        let delegate = ResolutionSelectorDelegate()
        return PigeonApiResolutionSelectorProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiImageInfoProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiImageInfoProxyApi {
        let delegate = ImageInfoDelegate()
        return PigeonApiImageInfoProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiImageProxyPlaneProxyProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiImageProxyPlaneProxyProxyApi {
        let delegate = ImageProxyDelegate.PlaneProxyDelegate()
        return PigeonApiImageProxyPlaneProxyProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiImageProxyProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiImageProxyProxyApi {
        let delegate = ImageProxyDelegate()
        return PigeonApiImageProxyProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiImageCaptureOnImageCapturedCallbackProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiImageCaptureOnImageCapturedCallbackProxyApi {
        let delegate = ImageCaptureDelegate.OnImageCapturedCallbackDelegate()
        return PigeonApiImageCaptureOnImageCapturedCallbackProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiImageAnalysisAnalyzerProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiImageAnalysisAnalyzerProxyApi {
        let delegate = ImageAnalysisDelegate.AnalyzerDelegate()
        return PigeonApiImageAnalysisAnalyzerProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiImageAnalysisAnalyzerImplProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiImageAnalysisAnalyzerImplProxyApi {
        let delegate = ImageAnalysisDelegate.AnalyzerImplDelegate()
        return PigeonApiImageAnalysisAnalyzerImplProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAVMetadataFaceObjectProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAVMetadataFaceObjectProxyApi {
        let delegate = AVMetadataFaceObjectDelegate()
        return PigeonApiAVMetadataFaceObjectProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAVMetadataMachineReadableCodeObjectProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAVMetadataMachineReadableCodeObjectProxyApi {
        let delegate = AVMetadataMachineReadableCodeObjectDelegate()
        return PigeonApiAVMetadataMachineReadableCodeObjectProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAVAnalyzerResultProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAVAnalyzerResultProxyApi {
        let delegate = AVAnalyzerDelegate.ResultDelegate()
        return PigeonApiAVAnalyzerResultProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAVAnalyzerResultConsumerProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAVAnalyzerResultConsumerProxyApi {
        let delegate = AVAnalyzerResultConsumerDelegate()
        return PigeonApiAVAnalyzerResultConsumerProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAVAnalyzerProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAVAnalyzerProxyApi {
        let delegate = AVAnalyzerDelegate()
        return PigeonApiAVAnalyzerProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiOutputOptionsProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiOutputOptionsProxyApi {
        let delegate = OutputOptionsDelegate()
        return PigeonApiOutputOptionsProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiFileOutputOptionsBuilderProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiFileOutputOptionsBuilderProxyApi {
        let delegate = FileOutputOptionsDelegate.BuilderDelegate()
        return PigeonApiFileOutputOptionsBuilderProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiFileOutputOptionsProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiFileOutputOptionsProxyApi {
        let delegate = FileOutputOptionsDelegate()
        return PigeonApiFileOutputOptionsProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAudioConfigProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAudioConfigProxyApi {
        let delegate = AudioConfigDelegate()
        return PigeonApiAudioConfigProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiAudioStatsProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiAudioStatsProxyApi {
        let delegate = AudioStatsDelegate()
        return PigeonApiAudioStatsProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiRecordingStatsProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiRecordingStatsProxyApi {
        let delegate = RecordingStatsDelegate()
        return PigeonApiRecordingStatsProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVideoRecordEventStatusProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVideoRecordEventStatusProxyApi {
        let delegate = VideoRecordEventDelegate.StatusDelegate()
        return PigeonApiVideoRecordEventStatusProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVideoRecordEventStartProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVideoRecordEventStartProxyApi {
        let delegate = VideoRecordEventDelegate.StartDelegate()
        return PigeonApiVideoRecordEventStartProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVideoRecordEventPauseProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVideoRecordEventPauseProxyApi {
        let delegate = VideoRecordEventDelegate.PauseDelegate()
        return PigeonApiVideoRecordEventPauseProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVideoRecordEventResumeProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVideoRecordEventResumeProxyApi {
        let delegate = VideoRecordEventDelegate.ResumeDelegate()
        return PigeonApiVideoRecordEventResumeProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiOutputResultsProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiOutputResultsProxyApi {
        let delegate = OutputResultsDelegate()
        return PigeonApiOutputResultsProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVideoRecordEventFinalizeProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVideoRecordEventFinalizeProxyApi {
        let delegate = VideoRecordEventDelegate.FinalizeDelegate()
        return PigeonApiVideoRecordEventFinalizeProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiVideoRecordEventConsumerProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiVideoRecordEventConsumerProxyApi {
        let delegate = VideoRecordEventConsumerDelegate()
        return PigeonApiVideoRecordEventConsumerProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiRecordingProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiRecordingProxyApi {
        let delegate = RecordingDelegate()
        return PigeonApiRecordingProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiCameraControllerProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiCameraControllerProxyApi {
        let delegate = CameraControllerDelegate()
        return PigeonApiCameraControllerProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
    
    func pigeonApiPreviewViewProxyApi(_ registrar: CameraXPigeonProxyApiRegistrar) -> PigeonApiPreviewViewProxyApi {
        let delegate = PreviewViewDelegate()
        return PigeonApiPreviewViewProxyApi(pigeonRegistrar: registrar, delegate: delegate)
    }
}
