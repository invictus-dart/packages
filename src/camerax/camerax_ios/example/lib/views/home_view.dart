import 'package:camerax/camerax.dart';
import 'package:clover/clover.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../main.dart';
import '../models.dart';
import '../view_models.dart';
import '../widgets.dart';
import 'codes_view.dart';
import 'faces_view.dart';
import 'raw_pixels_view.dart';
import 'thumbnail.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> with RouteAware {
  late final PageController _pageController;

  Offset? _onPanStartPosition;
  double? _onPanUpdateDx;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0, viewportFraction: 1 / 5);
  }

  // int? _exposureTime;

  @override
  Widget build(BuildContext context) {
    final viewModel = ViewModel.of<HomeViewModel>(context);
    final controller = viewModel.controller;
    final zoomState = viewModel.zoomState;
    // final lensApertureState = viewModel.lensApertureState;
    // final exposureTimeState = viewModel.exposureTimeState;
    // final sensitivityState = viewModel.sensitivityState;
    final mode = viewModel.mode;
    final flashMode = viewModel.flashMode;
    final savedUri = viewModel.savedUri;
    final isRecording = viewModel.isRecording;
    final imageModel = viewModel.imageModel;
    final codes = viewModel.codes;
    final faces = viewModel.faces;
    final pageDuration = 300.ms;
    const pageCurve = Curves.ease;
    return CupertinoPageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SafeArea(
            child: Container(
              margin: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                spacing: 20.0,
                children: [
                  if (flashMode != null)
                    AnimatedTapWidget(
                      duration: 100.ms,
                      onTap: () {
                        switch (flashMode) {
                          case ImageCapture$FlashMode.auto:
                            viewModel.setFlashMode(.on);
                          case ImageCapture$FlashMode.on:
                            viewModel.setFlashMode(.off);
                          case ImageCapture$FlashMode.off:
                            viewModel.setFlashMode(
                              viewModel.lensFacing == .front ? .screen : .auto,
                            );
                          case ImageCapture$FlashMode.screen:
                            viewModel.setFlashMode(.auto);
                        }
                      },
                      child: Container(
                        width: 48.0,
                        height: 48.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: CupertinoColors.quaternarySystemFill
                              .resolveFrom(context),
                        ),
                        child: Icon(
                          flashMode == ImageCapture$FlashMode.auto
                              ? CupertinoIcons.bolt_badge_a
                              : flashMode == ImageCapture$FlashMode.off
                              ? CupertinoIcons.bolt_slash
                              : flashMode == ImageCapture$FlashMode.screen
                              ? CupertinoIcons.light_max
                              : CupertinoIcons.bolt,
                          color: CupertinoColors.label.resolveFrom(context),
                        ),
                      ),
                    ),
                  AnimatedTapWidget(
                    duration: 100.ms,
                    onTap: () =>
                        viewModel.state ? viewModel.unbind() : viewModel.bind(),
                    child: Container(
                      width: 48.0,
                      height: 48.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: CupertinoColors.quaternarySystemFill.resolveFrom(
                          context,
                        ),
                      ),
                      child: Icon(
                        viewModel.state
                            ? CupertinoIcons.videocam
                            : CupertinoIcons.clear,
                        color: CupertinoColors.label.resolveFrom(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 0.5,
            color: CupertinoColors.systemFill.resolveFrom(context),
          ),
          Expanded(
            child: ClipRect(
              child: Stack(
                fit: StackFit.expand,
                // alignment: Alignment.center,
                children: [
                  PreviewWidget(
                    controller: controller,
                    // tlhc: true,
                    // implementationMode:
                    //     PreviewView$ImplementationMode.compatible,
                    // scaleType: PreviewView$ScaleType.fitCenter,
                    // screenFlashOverlayColor: CupertinoColors.activeGreen,
                  ),
                  // AnimatedContainer(
                  //   duration: 400.ms,
                  //   width: 240.0,
                  //   height: 240.0,
                  //   child: PreviewWidget(
                  //     controller: controller,
                  //     tlhc: false,
                  //     implementationMode:
                  //         PreviewView$ImplementationMode.performance,
                  //     scaleType: PreviewView$ScaleType.fillCenter,
                  //     screenFlashOverlayColor: CupertinoColors.activeGreen,
                  //   ),
                  // ),
                  if (imageModel != null)
                    Container(
                      alignment: Alignment.topRight,
                      margin: const EdgeInsets.all(20.0),
                      child: SizedBox(
                        width: 100.0,
                        child: RawPixelsView(
                          image: imageModel.image,
                          rotationDegrees: imageModel.rotationDegrees,
                        ),
                      ),
                    ),
                  if (codes.isNotEmpty) CodesView(codes: codes),
                  if (faces.isNotEmpty) FacesView(faces: faces),
                  if (zoomState != null)
                    Container(
                      alignment: Alignment.bottomCenter,
                      child: ZoomWidget(
                        minimum: zoomState.minZoomRatio,
                        maximum: zoomState.maxZoomRatio,
                        value: zoomState.zoomRatio,
                        onChanged: (value) => viewModel.setZoomRatio(value),
                      ),
                    ),
                  // Column(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   crossAxisAlignment: CrossAxisAlignment.center,
                  //   spacing: 16.0,
                  //   children: [
                  //     if (lensApertureState != null)
                  //       Text('A: ${lensApertureState.availableValues}'),
                  //     if (exposureTimeState != null)
                  //       Row(
                  //         mainAxisSize: MainAxisSize.min,
                  //         children: [
                  //           Text('E [${exposureTimeState.value}]'),
                  //           CupertinoSlider(
                  //             min: exposureTimeState.range.lower.toDouble(),
                  //             max: exposureTimeState.range.upper.toDouble(),
                  //             value: exposureTimeState.value.toDouble(),
                  //             divisions: 10,
                  //             onChanged: (value) {
                  //               viewModel.setExposureTime(value.toInt());
                  //             },
                  //           ),
                  //         ],
                  //       ),
                  //     if (sensitivityState != null)
                  //       Row(
                  //         mainAxisSize: MainAxisSize.min,
                  //         children: [
                  //           Text('S [${sensitivityState.value}]'),
                  //           CupertinoSlider(
                  //             min: sensitivityState.range.lower.toDouble(),
                  //             max: sensitivityState.range.upper.toDouble(),
                  //             value: sensitivityState.value.toDouble(),
                  //             divisions: 10,
                  //             onChanged: (value) {
                  //               viewModel.setSensitivity(value.toInt());
                  //             },
                  //           ),
                  //         ],
                  //       ),
                  //     CupertinoButton(
                  //       onPressed: () {
                  //         viewModel.clearArguments();
                  //       },
                  //       child: Text('Clear'),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),
          Container(
            height: 0.5,
            color: CupertinoColors.systemFill.resolveFrom(context),
          ),
          Column(
            children: [
              GestureDetector(
                onPanStart: (details) {
                  _onPanStartPosition = details.localPosition;
                },
                onPanUpdate: (details) {
                  final startPosition = _onPanStartPosition;
                  if (startPosition == null) {
                    return;
                  }
                  final previousDx = _onPanUpdateDx;
                  final dx = details.delta.dx;
                  if (previousDx != null &&
                      previousDx != 0.0 &&
                      dx != 0.0 &&
                      dx.sign != previousDx.sign) {
                    _onPanStartPosition = null;
                    _onPanUpdateDx = null;
                  } else {
                    _onPanUpdateDx = dx;
                    final updatePosition = details.localPosition;
                    final distance = (updatePosition.dx - startPosition.dx)
                        .abs();
                    if (distance > 20.0) {
                      final page = _pageController.page;
                      if (page == null) {
                        return;
                      }
                      if (dx > 0 && page > 0) {
                        _pageController.previousPage(
                          duration: pageDuration,
                          curve: pageCurve,
                        );
                      } else if (dx < 0 && page < 2) {
                        _pageController.nextPage(
                          duration: pageDuration,
                          curve: pageCurve,
                        );
                      }
                      _onPanStartPosition = null;
                      _onPanUpdateDx = null;
                    }
                  }
                },
                onPanEnd: (details) {
                  _onPanStartPosition = null;
                  _onPanUpdateDx = null;
                },
                onPanCancel: () {
                  _onPanStartPosition = null;
                  _onPanUpdateDx = null;
                },
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  height: 48.0,
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      final mode = CameraMode.values[index];
                      viewModel.setMode(mode);
                    },
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      GestureDetector(
                        onTap: () {
                          _pageController.animateToPage(
                            CameraMode.takePicture.index,
                            duration: pageDuration,
                            curve: pageCurve,
                          );
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          alignment: Alignment.center,
                          child: Text(
                            'Picture',
                            style: CupertinoTheme.of(context)
                                .textTheme
                                .textStyle
                                .copyWith(
                                  color: mode == CameraMode.takePicture
                                      ? CupertinoTheme.of(context).primaryColor
                                      : null,
                                ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          _pageController.animateToPage(
                            CameraMode.recordVideo.index,
                            duration: pageDuration,
                            curve: pageCurve,
                          );
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          alignment: Alignment.center,
                          child: Text(
                            'Video',
                            style: CupertinoTheme.of(context)
                                .textTheme
                                .textStyle
                                .copyWith(
                                  color: mode == CameraMode.recordVideo
                                      ? CupertinoTheme.of(context).primaryColor
                                      : null,
                                ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          _pageController.animateToPage(
                            CameraMode.rawValue.index,
                            duration: pageDuration,
                            curve: pageCurve,
                          );
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          alignment: Alignment.center,
                          child: Text(
                            'Raw',
                            style: CupertinoTheme.of(context)
                                .textTheme
                                .textStyle
                                .copyWith(
                                  color: mode == CameraMode.rawValue
                                      ? CupertinoTheme.of(context).primaryColor
                                      : null,
                                ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          _pageController.animateToPage(
                            CameraMode.barcodes.index,
                            duration: pageDuration,
                            curve: pageCurve,
                          );
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          alignment: Alignment.center,
                          child: Text(
                            'Code',
                            style: CupertinoTheme.of(context)
                                .textTheme
                                .textStyle
                                .copyWith(
                                  color: mode == CameraMode.barcodes
                                      ? CupertinoTheme.of(context).primaryColor
                                      : null,
                                ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          _pageController.animateToPage(
                            CameraMode.face.index,
                            duration: pageDuration,
                            curve: pageCurve,
                          );
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          alignment: Alignment.center,
                          child: Text(
                            'Face',
                            style: CupertinoTheme.of(context)
                                .textTheme
                                .textStyle
                                .copyWith(
                                  color: mode == CameraMode.face
                                      ? CupertinoTheme.of(context).primaryColor
                                      : null,
                                ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  AnimatedTapWidget(
                    duration: 100.ms,
                    onTap: savedUri == null
                        ? null
                        : () {
                            context.go('/viewer?uri=${savedUri.toFilePath()}');
                          },
                    child: Container(
                      width: 48.0,
                      height: 48.0,
                      clipBehavior: Clip.antiAlias,
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      child: savedUri == null
                          ? Icon(
                              CupertinoIcons.photo,
                              color: CupertinoColors.label.resolveFrom(context),
                            )
                          : Thumbnail(uri: savedUri),
                    ),
                  ),
                  Container(
                    width: 60.0,
                    height: 60.0,
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 2.0,
                        color: CupertinoColors.label.resolveFrom(context),
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: AnimatedTapWidget(
                      duration: 100.ms,
                      onTap:
                          mode == CameraMode.takePicture ||
                              mode == CameraMode.recordVideo
                          ? () {
                              if (mode == CameraMode.takePicture) {
                                viewModel.takePicture();
                              } else if (isRecording) {
                                viewModel.stopRecording();
                              } else {
                                viewModel.startRecording();
                              }
                            }
                          : null,
                      // onTap: () async {
                      //   final exposureTime = _exposureTime;
                      //   final newValue =
                      //       exposureTime == null ? 50 * 1000 * 1000 : null;
                      //   await viewModel.setExposureTime(newValue);
                      //   _exposureTime = newValue;
                      // },
                      child: Container(
                        margin: const EdgeInsets.all(2.0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isRecording
                              ? CupertinoColors.systemRed.resolveFrom(context)
                              : CupertinoColors.label.resolveFrom(context),
                        ),
                      ),
                    ),
                  ),
                  AnimatedTapWidget(
                    duration: 100.ms,
                    onTap: () {
                      viewModel.toggleLensFacing();
                    },
                    child: Container(
                      width: 48.0,
                      height: 48.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: CupertinoColors.quaternarySystemFill.resolveFrom(
                          context,
                        ),
                      ),
                      child: FlipWidget(
                        duration: 100.ms,
                        front: Icon(
                          CupertinoIcons.switch_camera,
                          color: CupertinoColors.label.resolveFrom(context),
                        ),
                        back: Transform.flip(
                          flipX: true,
                          child: Icon(
                            CupertinoIcons.switch_camera,
                            color: CupertinoColors.label.resolveFrom(context),
                          ),
                        ),
                        flip:
                            viewModel.lensFacing ==
                            CameraSelector$LensFacing.back,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40.0),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == null) {
      return;
    }
    routeObserver.subscribe(this, route);
  }

  @override
  void didPushNext() {
    super.didPushNext();
    final viewModel = ViewModel.of<HomeViewModel>(context);
    viewModel.unbind();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    final viewModel = ViewModel.of<HomeViewModel>(context);
    viewModel.bind();
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    _pageController.dispose();
    super.dispose();
  }
}
