import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:meta/meta.dart';
import 'package:mime/mime.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/category_models/category_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';
import 'dart:io' show Platform;

part 'add_product_event.dart';
part 'add_product_state.dart';

class AddProductBloc extends Bloc<AddProductEvent, AddProductState> {
  var productRemoteDatasource = sl<ProductRemoteDatasource>();
  AddProductBloc() : super(AddProductInitial()) {
    on<FetchAddProductResource>(mapFetchAddProductResourceToState);

    on<OpenGalleryEvent>(mapOpenGalleryEventToState);

    on<OpenCameraEvent>(mapOpenCameraEventToState);

    on<BackToInitial>(mapBackToInitialToState);

    on<CompleteGalleryPicker>(mapCompleteGalleryPickerToState);

    on<SubmitNewProduct>(mapSubmitNewProductToState);
  }

  void mapFetchAddProductResourceToState(
      FetchAddProductResource event, emit) async {
    emit(FetchAddProductResourceLoading());
    try {
      final categoryResponse = await productRemoteDatasource.fetchCategory();

      emit(FetchAddProductResourceSuccess(
          category: CategoryModels(
              result: categoryResponse
                  .map((e) => CategoryData.fromJson(e))
                  .toList())));
    } catch (e) {
      print(state);
      emit(FetchAddProductResourceFailure(message: e.toString()));
    }
  }

  void mapOpenGalleryEventToState(OpenGalleryEvent event, emit) async {
    // emit(OpenGalleryLoading());
    bool perm = false;
    try {
      if (Platform.isIOS) {
        if (await Permission.photos.request().isGranted) {
          perm = true;
        }
      } else {
        final AndroidDeviceInfo android = await DeviceInfoPlugin().androidInfo;

        final int sdkInt = android.version.sdkInt ?? 0;

        perm =
            sdkInt > 32 ? await permissionPhotos() : await permissionStorage();
      }

      if (perm) {
        final List<AssetPathEntity> paths =
            await PhotoManager.getAssetPathList();

        List<AssetEntity> listAsset = [];

        for (var e in paths) {
          var listStaged = await e.getAssetListPaged(page: 0, size: 80);
          listAsset.addAll(listStaged);
        }
        emit(OpenGallerySuccess(listPaths: listAsset));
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
      await Future.delayed(const Duration(milliseconds: 100));

      emit(CompleteGalleryEditVideo(
        selectedFile: event.selectedPicture,
        file: Uri.parse(event.selectedPicture
            .where((e) => e['type'] == 'video' && e['uploaded'] == false)
            .first['file']
            .path
            .toString()),
      ));
    } else {
      emit(GalleryPickerFinished(selectedFiles: event.selectedPicture));
      emit(AddProductInitial());
    }
  }

  void mapSubmitNewProductToState(SubmitNewProduct event, emit) async {
    emit(SubmitNewProductLoading());
    try {
      final directoryDefault = await getApplicationDocumentsDirectory();
      final response = await productRemoteDatasource.createProduct(
        title: event.title,
        category: event.category,
        description: event.description,
        price: event.price,
        dimensionWidth: event.dimensionWidth,
        dimensionHeight: event.dimensionHeight,
        dimensionLength: event.dimensionLength,
        dimensionWeight: event.dimensionWeight,
        brand: event.brand,
        material: event.material,
        condition: event.condition,
      );
      List<int> uploaded = [];

      if (response['id'] != null) {
        for (var e in event.file) {
          var files = e['file'] as File;

          if (!lookupMimeType(files.path)!.contains('video')) {
            final compress = await FlutterImageCompress.compressAndGetFile(
                files.path,
                '${directoryDefault.path}${files.path.split('/').last}',
                quality: 50);
            files = File(compress!.path);
          }

          await productRemoteDatasource
              .uploadImage(
            id: response['id'].toString(),
            file: files,
          )
              .then((e) {
            if (e['message'] == 'UPLOADED') {
              uploaded.add(1);
            }
          });
        }
        if (uploaded.length == event.file.length) {
          emit(SubmitNewProductSuccess());
        }
      } else {
        emit(SubmitNewProductFailure(message: 'Upload failure'));
      }
    } catch (e) {
      emit(SubmitNewProductFailure(message: e.toString()));
    }
  }

  Future<bool> permissionPhotos() async {
    bool hasPhotosPermission = false;
    final PermissionStatus try0 = await Permission.photos.status;
    if (try0 == PermissionStatus.granted) {
      hasPhotosPermission = true;
    } else {
      final PermissionStatus try1 = await Permission.photos.request();
      if (try1 == PermissionStatus.granted) {
        hasPhotosPermission = true;
      } else {}
    }
    return Future<bool>.value(hasPhotosPermission);
  }

  Future<bool> permissionStorage() async {
    bool hasStoragePermission = false;
    final PermissionStatus try0 = await Permission.storage.status;

    if (try0 == PermissionStatus.granted) {
      hasStoragePermission = true;
    } else {
      final PermissionStatus try1 = await Permission.storage.request();
      if (try1 == PermissionStatus.granted) {
        hasStoragePermission = true;
      } else {}
    }
    return Future<bool>.value(hasStoragePermission);
  }
}
