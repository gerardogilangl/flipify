part of 'add_product_bloc.dart';

@immutable
sealed class AddProductEvent {}

class OpenGalleryEvent extends AddProductEvent {}

class BackToInitial extends AddProductEvent {}

class OpenCameraEvent extends AddProductEvent {}
