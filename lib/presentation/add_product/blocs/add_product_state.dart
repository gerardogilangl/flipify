part of 'add_product_bloc.dart';

@immutable
sealed class AddProductState {}

final class AddProductInitial extends AddProductState {}

class OpenGalleryLoading extends AddProductState {}

class OpenGalleryFailure extends AddProductState {
  final String message;

  OpenGalleryFailure({
    required this.message,
  });
}

class OpenGallerySuccess extends AddProductState {
  final List<AssetEntity> listPaths;

  OpenGallerySuccess({
    required this.listPaths,
  });
}

class OpenCameraLoading extends AddProductState {}

class OpenCameraFailure extends AddProductState {
  final String message;

  OpenCameraFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class OpenCameraSuccess extends AddProductState {
  final List<AssetEntity> listPaths;

  OpenCameraSuccess({
    required this.listPaths,
  });

  @override
  List<Object> get props => [
        listPaths,
      ];
}

class CompleteGalleryEditVideo extends AddProductState {
  final List<Map<String, dynamic>> selectedFile;

  CompleteGalleryEditVideo({
    required this.selectedFile,
  });

  @override
  List<Object> get props => [selectedFile];
}
