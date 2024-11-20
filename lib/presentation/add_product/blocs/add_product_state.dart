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

class CompleteGalleryEditVideoLoading extends AddProductState {}

class CompleteGalleryEditVideo extends AddProductState {
  final List<Map<String, dynamic>> selectedFile;
  final Uri file;

  CompleteGalleryEditVideo({
    required this.selectedFile,
    required this.file,
  });

  @override
  List<Object> get props => [selectedFile];
}

class GalleryPickerFinished extends AddProductState {
  List<Map<String, dynamic>> selectedFiles;

  GalleryPickerFinished({
    required this.selectedFiles,
  });

  @override
  List<Object> get props => [selectedFiles];
}

class SubmitNewProductLoading extends AddProductState {}

class SubmitNewProductFailure extends AddProductState {
  final String message;
  SubmitNewProductFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class SubmitNewProductSuccess extends AddProductState {}

class FetchAddProductResourceLoading extends AddProductState {}

class FetchAddProductResourceFailure extends AddProductState {
  final String message;

  FetchAddProductResourceFailure({
    required this.message,
  });

  @override
  List<Object> get props => [
        message,
      ];
}

class FetchAddProductResourceSuccess extends AddProductState {
  final CategoryModels category;
  final ConditionModels conditon;
  final MaterialModels material;

  FetchAddProductResourceSuccess({
    required this.category,
    required this.conditon,
    required this.material,
  });

  @override
  List<Object> get props => [category];
}
