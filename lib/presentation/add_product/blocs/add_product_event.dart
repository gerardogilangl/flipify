part of 'add_product_bloc.dart';

@immutable
sealed class AddProductEvent {}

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
