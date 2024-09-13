import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'translation_event.dart';
part 'translation_state.dart';

class TranslationBloc extends Bloc<TranslationEvent, TranslationState> {
  TranslationBloc() : super(TranslationInitial()) {
    on<FetchTranslation>(mapFetchTranslationToState);

    on<ChangeTranslation>(mapChangeTranslationToState);
  }

  void mapFetchTranslationToState(FetchTranslation event, emit) async {
    emit(FetchTranslationLoading());
    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      final locale = sharedPreferences.getString('locale');
      emit(FetchTranslationSuccess(locale: locale ?? 'en'));
    } catch (e) {
      emit(FetchTranslationFailure(message: e.toString()));
    }
  }

  void mapChangeTranslationToState(ChangeTranslation event, emit) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString('locale', event.locale);
    add(FetchTranslation());
  }
}
