part of 'add_product_bloc.dart';

@immutable
sealed class AddProductEvent {}

class FetchAddProductResource extends AddProductEvent {}

class OpenGalleryEvent extends AddProductEvent {}

class BackToInitial extends AddProductEvent {}

class OpenCameraEvent extends AddProductEvent {}

class CompleteGalleryPicker extends AddProductEvent {
  final List<Map<String, dynamic>> selectedPicture;

  CompleteGalleryPicker({
    required this.selectedPicture,
  });

  @override
  List<Object> get props => [selectedPicture];
}

class SubmitNewProduct extends AddProductEvent {
  final String title;
  final String category;
  final String description;
  final int price;
  final int dimensionWidth;
  final int dimensionHeight;
  final int dimensionLength;
  final int dimensionWeight;
  final String brand;
  final String material;
  final String condition;
  final String stock;
  final List<Map<String, dynamic>> file;

  SubmitNewProduct({
    required this.title,
    required this.category,
    required this.description,
    required this.price,
    required this.dimensionWidth,
    required this.dimensionHeight,
    required this.dimensionLength,
    required this.dimensionWeight,
    required this.brand,
    required this.material,
    required this.condition,
    required this.file,
    required this.stock,
  });

  @override
  List<Object> get props => [
        title,
        category,
        description,
        price,
        dimensionHeight,
        dimensionHeight,
        dimensionWeight,
        dimensionWeight,
      ];
}
