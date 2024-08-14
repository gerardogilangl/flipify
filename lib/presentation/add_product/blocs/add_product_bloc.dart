import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';

part 'add_product_event.dart';
part 'add_product_state.dart';

class AddProductBloc extends Bloc<AddProductEvent, AddProductState> {
  AddProductBloc() : super(AddProductInitial()) {
    on<OpenGalleryEvent>(mapOpenGalleryEventToState);

    on<OpenCameraEvent>(mapOpenCameraEventToState);

    on<BackToInitial>(mapBackToInitialToState);

    on<CompleteGalleryPicker>(mapCompleteGalleryPickerToState);
  }

  void mapOpenGalleryEventToState(OpenGalleryEvent event, emit) async {
    emit(OpenGalleryLoading());
    try {
      if (await Permission.photos.request().isGranted) {
        final List<AssetPathEntity> paths =
            await PhotoManager.getAssetPathList();

        List<AssetEntity> listAsset = [];

        for (var e in paths) {
          var listStaged = await e.getAssetListPaged(page: 0, size: 80);
          listAsset.addAll(listStaged);
        }

        emit(OpenGallerySuccess(
          listPaths: listAsset,
        ));
      } else {
        // openAppSettings();
        emit(OpenGalleryFailure(message: 'Please give app media permissions'));
      }
    } catch (e) {
      emit(OpenGalleryFailure(message: e.toString()));
    }
  }

  void mapOpenCameraEventToState(OpenCameraEvent event, emit) async {
    emit(OpenCameraLoading());
    try {
      List<AssetEntity> listPath = [];
      if (await Permission.photos.request().isGranted) {
        final List<AssetPathEntity> paths =
            await PhotoManager.getAssetPathList();

        print(paths);
        List<AssetEntity> listAsset = [];

        for (var e in paths) {
          var listStaged = await e.getAssetListPaged(page: 0, size: 80);
          listAsset.addAll(listStaged);
        }

        listPath = listAsset;
      }
      if (await Permission.camera.request().isGranted) {
        emit(OpenCameraSuccess(
          listPaths: listPath,
        ));
      } else {
        emit(OpenCameraFailure(message: 'Camera permission is denied'));
      }
    } catch (e) {
      emit(OpenCameraFailure(message: e.toString()));
    }
  }

  void mapBackToInitialToState(BackToInitial event, emit) {
    emit(AddProductInitial());
  }

  void mapCompleteGalleryPickerToState(
      CompleteGalleryPicker event, emit) async {
    emit(CompleteGalleryEditVideoLoading());
    if (event.selectedPicture
            .where((e) => e['type'] == 'video' && e['uploaded'] == false)
            .firstOrNull !=
        null) {
      await Future.delayed(const Duration(seconds: 1));

      for (var e in event.selectedPicture) {
        print(e);
      }

      emit(CompleteGalleryEditVideo(
          selectedFile: event.selectedPicture,
          file: Uri.parse(event.selectedPicture
              .where((e) => e['type'] == 'video' && e['uploaded'] == false)
              .first['file']
              .path
              .toString())));
    } else {
      emit(GalleryPickerFinished(selectedFiles: event.selectedPicture));
      emit(AddProductInitial());
    }
  }
}
