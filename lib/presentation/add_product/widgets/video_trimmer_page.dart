import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/add_product/blocs/add_product_bloc.dart';
// import 'package:video_compress/video_compress.dart';
// import 'package:video_trimmer/video_trimmer.dart';

class VideoTrimmerPage extends StatefulWidget {
  final Uri file;
  final List<Map<String, dynamic>> selectedFiles;
  const VideoTrimmerPage({
    super.key,
    required this.file,
    required this.selectedFiles,
  });

  @override
  State<VideoTrimmerPage> createState() => _VideoTrimmerPageState();
}

class _VideoTrimmerPageState extends State<VideoTrimmerPage> {
  // final Trimmer videoTrimmer = Trimmer();
  double startValue = 0;
  double endValue = 0;
  bool isPlaying = false;
  bool isCompressing = false;

  List<Map<String, dynamic>> selectedFiles = [];

  @override
  void initState() {
    super.initState();
    setState(() {
      initSelectedVideo();
      // videoTrimmer.loadVideo(videoFile: File.fromUri(widget.file));
    });
  }

  @override
  void dispose() {
    super.dispose();
    // videoTrimmer.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          leading: InkWell(
            onTap: () {
              context.read<AddProductBloc>().add(OpenGalleryEvent());
            },
            child: const Icon(
              Icons.arrow_back_ios,
              size: 16,
              color: Colors.black,
            ),
          ),
          title: Text(
            'Edit video',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              InkWell(
                onTap: () {
                  if (!isPlaying) {
                    // videoTrimmer.videoPlaybackControl(
                    //     startValue: startValue, endValue: endValue);
                  } else {
                    // videoTrimmer.videoPlayerController!.pause();
                  }
                },
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height / 1.5,
                  // child: VideoViewer(trimmer: videoTrimmer)
                ),
              ),
              // TrimViewer(
              //   trimmer: videoTrimmer,
              //   viewerHeight: 50.0,
              //   showDuration: false,
              //   viewerWidth: MediaQuery.of(context).size.width,
              //   maxVideoLength: const Duration(seconds: 10),
              //   onChangeStart: (value) {
              //     setState(() {
              //       startValue = value;
              //     });
              //   },
              //   onChangeEnd: (value) {
              //     setState(() {
              //       endValue = value;
              //     });
              //   },
              //   onChangePlaybackState: (value) {
              //     setState(() {
              //       isPlaying = value;
              //     });
              //   },
              //   editorProperties: const TrimEditorProperties(
              //     borderPaintColor: Colors.green,
              //     scrubberPaintColor: Colors.red,
              //   ),
              // ),
              const SizedBox(
                height: 16,
              ),
              ElevatedButton(
                onPressed: !isCompressing
                    ? () {
                        print(widget.file.path);
                        setState(() {
                          var check = selectedFiles
                              .where((e) =>
                                  e['file'].path.toString() ==
                                  widget.file.path.toString())
                              .firstOrNull;

                          if (check != null) {
                            // videoTrimmer.saveTrimmedVideo(
                            //     startValue: startValue,
                            //     endValue: endValue,
                            //     onSave: (val) async {
                            //       setState(() {
                            //         isCompressing = true;
                            //       });
                            //       if (val != null) {
                            //         // var mediaInfo =
                            //         //     await VideoCompress.compressVideo(
                            //         //   val,
                            //         //   quality: VideoQuality.LowQuality,
                            //         //   deleteOrigin: false,
                            //         // );
                            //         // if (mediaInfo != null) {
                            //         //   setState(() {
                            //         //     selectedFiles.firstWhere((e) =>
                            //         //         e['file'].path.toString() ==
                            //         //         widget.file
                            //         //             .toString())['uploaded'] = true;

                            //         //     selectedFiles.firstWhere((e) =>
                            //         //             e['file'].path.toString() ==
                            //         //             widget.file
                            //         //                 .toString())['file'] =
                            //         //         File.fromUri(Uri.parse(
                            //         //             mediaInfo!.file!.path));
                            //         //     context.read<AddProductBloc>().add(
                            //         //           CompleteGalleryPicker(
                            //         //               selectedPicture:
                            //         //                   selectedFiles),
                            //         //         );
                            //         //     isCompressing = false;
                            //         //   });
                            //         // }
                            //       }
                            //     });
                          }
                        });
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(MediaQuery.of(context).size.width / 4, 50),
                  backgroundColor: MainColors.primaryPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Upload Video',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  void initSelectedVideo() {
    setState(() {
      for (var e in widget.selectedFiles) {
        selectedFiles.add(e);
      }
    });
  }
}
