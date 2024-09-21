part of 'translation_bloc.dart';

class TranslationEvent extends Equatable {
  const TranslationEvent();

  @override
  List<Object> get props => [];
}

class FetchTranslation extends TranslationEvent {}

class ChangeTranslation extends TranslationEvent {
  final String locale;

  const ChangeTranslation({
    required this.locale,
  });

  @override
  List<Object> get props => [locale];
}
