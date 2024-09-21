part of 'translation_bloc.dart';

class TranslationState extends Equatable {
  const TranslationState();

  @override
  List<Object> get props => [];
}

class TranslationInitial extends TranslationState {}

class FetchTranslationLoading extends TranslationState {}

class FetchTranslationFailure extends TranslationState {
  final String message;

  const FetchTranslationFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchTranslationSuccess extends TranslationState {
  final String locale;

  const FetchTranslationSuccess({
    required this.locale,
  });

  @override
  List<Object> get props => [locale];
}
