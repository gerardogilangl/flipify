import 'dart:developer';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mime/mime.dart';
import 'package:path_provider/path_provider.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/add_product/blocs/add_product_bloc.dart';
import 'package:video_thumbnail/video_thumbnail.dart' as vt;

class CameraPickerPage extends StatefulWidget {
  final List<AssetEntity> listPaths;
  final Function(List<XFile> results) onFinishedCapture;
  const CameraPickerPage({
    super.key,
    required this.listPaths,
    required this.onFinishedCapture,
  });

  @override
  State<CameraPickerPage> createState() => _CameraPickerPageState();
}

class _CameraPickerPageState extends State<CameraPickerPage>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  List<CameraDescription> availableCamera = [];
  late CameraController cameraController;
  List<XFile> capturedImages = [];
  late Future<void> _initializeControllerFuture;

  // Gallery Preview
  List<Map<String, dynamic>> filesExtract = [];
  List<File?> files = [];

  bool isFlashMode = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    availableCamerasCheck();
    extract();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    cameraController.dispose();
    super.dispose();
  }

  void availableCamerasCheck() async {
    final cameras = await availableCameras();
    setState(() {
      availableCamera = cameras;

      if (cameras.isNotEmpty) {
        cameraController = CameraController(
          cameras.first,
          ResolutionPreset.medium,
          enableAudio: false,
          imageFormatGroup: ImageFormatGroup.jpeg,
        );
      }
    });
    _initializeControllerFuture = cameraController.initialize();
    cameraController.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {});
    }).catchError((Object e) {
      if (e is CameraException) {
        switch (e.code) {
          case 'CameraAccessDenied':
            // Handle access errors here.
            break;
          default:
            // Handle other errors here.
            break;
        }
      }
    });
  }

  void setFlashMode() {
    setState(() {
      if (!isFlashMode) {
        cameraController.setFlashMode(FlashMode.always);
        isFlashMode = true;
      } else {
        cameraController.setFlashMode(FlashMode.off);
        isFlashMode = false;
      }
    });
  }

  void switchCamera() {
    if (availableCamera.isNotEmpty) {
      setState(() {
        if (cameraController.description == availableCamera.first) {
          cameraController.setDescription(availableCamera.last);
        } else {
          cameraController.setDescription(availableCamera.first);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: InkWell(
          onTap: () {
            context.read<AddProductBloc>().add(BackToInitial());
          },
          child: const Icon(
            Icons.arrow_back_ios,
            size: 16,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        title: Text(
          'Take a picture',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: availableCamera.isNotEmpty
          ? SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 24),
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height / 9,
                    color: Colors.black,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {},
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(right: 16),
                              child: InkWell(
                                onTap: setFlashMode,
                                child: SvgPicture.asset(
                                  'assets/icons/bolt.svg',
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: switchCamera,
                              child: const Icon(
                                Icons.flip_camera_ios_sharp,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  FutureBuilder<void>(
                    future: _initializeControllerFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        return SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height / 1.838,
                          child: CameraPreview(
                            cameraController,
                          ),
                        );
                      }
                      return Container();
                    },
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 40),
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height / 4,
                    color: Colors.black,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: capturedImages.map((e) {
                              return Container(
                                margin: const EdgeInsets.only(right: 16),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: MainColors.gray300,
                                        borderRadius: BorderRadius.circular(8),
                                        image: DecorationImage(
                                          image: FileImage(
                                            File.fromUri(
                                              Uri.parse(e.path),
                                            ),
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            offset: const Offset(0, 5),
                                            color: Colors.black.withOpacity(.1),
                                            blurRadius: 10,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      top: -5,
                                      right: -5,
                                      child: InkWell(
                                        onTap: () {
                                          setState(() {
                                            capturedImages.remove(e);
                                          });
                                        },
                                        child: Container(
                                          width: 16,
                                          height: 16,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: MainColors.gray300,
                                          ),
                                          child: const Icon(
                                            Icons.close,
                                            size: 7,
                                            color: MainColors.gray50,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(bottom: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              InkWell(
                                onTap: () {
                                  context
                                      .read<AddProductBloc>()
                                      .add(OpenGalleryEvent());
                                },
                                child: Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(9),
                                    color: MainColors.gray600,
                                    image: filesExtract.isNotEmpty
                                        ? DecorationImage(
                                            image: FileImage(File.fromUri(
                                                Uri.parse(filesExtract
                                                    .first['thumbnail']
                                                    .toString()))),
                                            fit: BoxFit.cover,
                                          )
                                        : null,
                                  ),
                                ),
                              ),
                              Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),
                                child: InkWell(
                                  onTap: () async {
                                    if (!cameraController.value.isInitialized) {
                                      debugPrint(
                                          'camera is taking not initialized');
                                    }

                                    try {
                                      if (cameraController
                                          .value.isTakingPicture) {
                                        log('camera is taking a picture');
                                      } else {
                                        await _initializeControllerFuture;
                                        await cameraController
                                            .takePicture()
                                            .then((file) {
                                          if (mounted) {
                                            log(file.name.toString());
                                            setState(() {
                                              capturedImages.add(file);
                                            });
                                          }
                                        });
                                      }
                                    } on CameraException catch (e) {
                                      debugPrint(
                                          'Error occured while taking picture: $e');
                                    }
                                  },
                                  child: Center(
                                    child: Container(
                                      width: 59,
                                      height: 59,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  widget.onFinishedCapture(capturedImages);
                                },
                                child: Container(
                                  width: 48,
                                  height: 48,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: MainColors.gray600,
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.arrow_forward,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ))
          : Center(
              child: Text(
                'Camera not available',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraControllers = cameraController;
    log(state.toString());

    if (cameraControllers == null || !cameraControllers.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      cameraController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      availableCamerasCheck();
    }
  }

  void extract() async {
    for (var e in widget.listPaths) {
      var file = await e.file;
      setState(() {
        files.add(file);
      });
    }

    for (var d in files) {
      var path = '';
      if (filesExtract
              .where((e) => e['thumbnail'] == d!.uri.toString())
              .firstOrNull ==
          null) {
        if (lookupMimeType(d!.path).toString().contains('video')) {
          vt.VideoThumbnail.thumbnailFile(
            video: d.uri.toFilePath(),
            imageFormat: vt.ImageFormat.PNG,
            thumbnailPath: (await getTemporaryDirectory()).path,
            maxWidth: 128,
            quality: 25,
          ).then((e) {
            path = e ?? '';
            setState(() {
              filesExtract.add({
                'thumbnail': path,
                'file': d,
                'type': 'video',
              });
            });
          });
        } else {
          setState(() {
            filesExtract.add({
              'thumbnail': d.uri.toString(),
              'file': d,
              'type': 'photo',
            });
          });
        }
      }
    }
  }
}
