import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class CameraPickerPage extends StatefulWidget {
  const CameraPickerPage({super.key});

  @override
  State<CameraPickerPage> createState() => _CameraPickerPageState();
}

class _CameraPickerPageState extends State<CameraPickerPage> {
  List<CameraDescription> availableCamera = [];
  @override
  void initState() {
    super.initState();
    availableCamerasCheck();
  }

  void availableCamerasCheck() async {
    final cameras = await availableCameras();
    setState(() {
      availableCamera = cameras;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: InkWell(
          onTap: () {},
          child: const Icon(
            Icons.arrow_back_ios,
            size: 16,
            color: Colors.black,
          ),
        ),
        title: Text(
          'Take a picture',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: Column(
        children: [],
      ),
    );
  }
}
