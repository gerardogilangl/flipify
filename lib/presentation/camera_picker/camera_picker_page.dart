import 'dart:developer';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:path_provider/path_provider.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/add_product/blocs/add_product_bloc.dart';

class CameraPickerPage extends StatefulWidget {
  const CameraPickerPage({super.key});

  @override
  State<CameraPickerPage> createState() => _CameraPickerPageState();
}

class _CameraPickerPageState extends State<CameraPickerPage> {
  List<CameraDescription> availableCamera = [];
  late CameraController cameraController;
  List<XFile> capturedImages = [];

  @override
  void initState() {
    super.initState();
    availableCamerasCheck();
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  void availableCamerasCheck() async {
    final cameras = await availableCameras();
    setState(() {
      availableCamera = cameras;
      print(cameras);
      if (cameras.isNotEmpty) {
        cameraController =
            CameraController(cameras[0], ResolutionPreset.medium);
      }
    });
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          ? Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Column(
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
                                onTap: () {},
                                child: SvgPicture.asset(
                                  'assets/icons/bolt.svg',
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {},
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
                  Listener(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height / 1.838,
                      child: CameraPreview(
                        cameraController,
                        child: Row(
                          children: capturedImages.map((img) {
                            return Text(
                              img.toString(),
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 40),
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height / 4,
                    color: Colors.black,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(9),
                                color: MainColors.gray600,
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
                                  if (cameraController.value.isTakingPicture) {
                                    debugPrint('camera is taking a picture');
                                  }

                                  try {
                                    await cameraController
                                        .setFocusMode(FocusMode.locked);

                                    await cameraController
                                        .setExposureMode(ExposureMode.locked);

                                    await cameraController
                                        .takePicture()
                                        .then((file) {
                                      if (mounted) {
                                        setState(() {
                                          capturedImages.add(file);
                                        });
                                      }
                                    });
                                    await cameraController
                                        .setFocusMode(FocusMode.auto);
                                    await cameraController
                                        .setExposureMode(ExposureMode.auto);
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
                            Container(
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
                          ],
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

  // #docregion AppLifecycle
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraControllers = cameraController;
    log(state.toString());
    // App state changed before we got the chance to initialize.
    if (cameraControllers == null || !cameraControllers.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      cameraController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      availableCamerasCheck();
    }
  }
}
