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
