import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:mime/mime.dart';
import 'package:path_provider/path_provider.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/add_product/blocs/add_product_bloc.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class GalleryPickerPage extends StatefulWidget {
  final List<AssetEntity> listPaths;
  final List<Map<String, dynamic>> selectedFiles;
  final Function(Map<String, dynamic> file) onFileSelected;
  const GalleryPickerPage({
    super.key,
    required this.listPaths,
    required this.selectedFiles,
    required this.onFileSelected,
  });

  @override
  State<GalleryPickerPage> createState() => _GalleryPickerPageState();
}

class _GalleryPickerPageState extends State<GalleryPickerPage> {
  List<File?> files = [];
  List<Map<String, dynamic>> filesExtract = [];
  List<Map<String, dynamic>> selectedFiles = [];

  @override
  void initState() {
    super.initState();
    extract();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: MainColors.gray50,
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
          titleSpacing: 0,
          title: Text(
            'Recents',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TabBar(
                  onTap: (val) {},
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorColor: MainColors.green500,
                  dividerColor: MainColors.gray300,
                  unselectedLabelStyle: MainFonts.mainFonts.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  labelStyle: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black),
                  tabs: const [
                    Tab(
                      text: 'All',
                    ),
                    Tab(
                      text: 'Photos',
                    ),
                    Tab(
                      text: 'Videos',
                    ),
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                Wrap(
                  runAlignment: WrapAlignment.start,
                  alignment: WrapAlignment.start,
                  children: filesExtract.map((e) {
                    return InkWell(
                      onTap: () {
                        setState(() {
                          if (selectedFiles.contains(e)) {
                            selectedFiles.removeWhere(
                                (data) => data['thumbnail'] == e['thumbnail']);
                          } else {
                            selectedFiles.add(e);
                          }
                        });
                      },
                      child: Container(
                        width: 115,
                        height: 115,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: FileImage(
                              File.fromUri(Uri.parse(e['thumbnail'])),
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              margin: const EdgeInsets.all(8),
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: selectedFiles
                                            .where((elems) =>
                                                elems['thumbnail'] ==
                                                e['thumbnail'])
                                            .firstOrNull !=
                                        null
                                    ? MainColors.primaryPurple
                                    : Colors.black.withOpacity(.3),
                                border: Border.all(
                                  color: MainColors.primaryPurple,
                                ),
                              ),
                              child: selectedFiles
                                          .where((elems) =>
                                              elems['thumbnail'] ==
                                              e['thumbnail'])
                                          .firstOrNull !=
                                      null
                                  ? Center(
                                      child: Text(
                                        (selectedFiles.indexOf(selectedFiles
                                                    .where((elems) =>
                                                        elems['thumbnail'] ==
                                                        e['thumbnail'])
                                                    .firstOrNull!) +
                                                1)
                                            .toString(),
                                        style: MainFonts.mainFonts.copyWith(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Row(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: 100,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, -2),
                    blurRadius: 10,
                    color: Colors.black.withOpacity(.12),
                  )
                ],
              ),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      context.read<AddProductBloc>().add(CompleteGalleryPicker(
                            selectedPicture: selectedFiles,
                          ));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MainColors.primaryPurple,
                      minimumSize: Size(MediaQuery.of(context).size.width, 45),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Next (${selectedFiles.length})',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
          VideoThumbnail.thumbnailFile(
            video: d.uri.toFilePath(),
            imageFormat: ImageFormat.PNG,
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
                'uploaded': false,
              });
            });
          });
        } else {
          setState(() {
            filesExtract.add({
              'thumbnail': d.uri.toString(),
              'file': d,
              'type': 'photo',
              'uploaded': true,
            });
          });
        }
      }
    }

    for (var e in widget.selectedFiles) {
      setState(() {
        selectedFiles.add(e);
      });
    }
  }
}
