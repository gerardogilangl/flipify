import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

  void availableCamerasCheck() async {
    final cameras = await availableCameras();
    setState(() {
      availableCamera = cameras;
      if (cameras.isNotEmpty) {
        cameraController = CameraController(cameras[0], ResolutionPreset.max);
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
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height / 1.838,
                      child: CameraPreview(cameraController)),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 40),
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height / 4,
                    color: Colors.black,
                    child: Column(
                      children: [
                        Row(
                          children: capturedImages.map((img) {
                            return Text(
                              img.path,
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            );
                          }).toList(),
                        ),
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
                                  final image =
                                      await cameraController.takePicture();
                                  setState(() {
                                    capturedImages.add(image);
                                  });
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
}
