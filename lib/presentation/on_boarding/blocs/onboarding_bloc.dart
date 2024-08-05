import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

part 'onboarding_event.dart';
part 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final LocalDatasource localDatasource;
  OnboardingBloc({
    required this.localDatasource,
  }) : super(OnboardingInitial()) {
    on<OnboardingInit>(mapOnboardingInitToState);
  }

  void mapOnboardingInitToState(OnboardingInit event, emit) async {
    emit(OnboardingInitial());
    try {
      await localDatasource.init();
      var loginDataEmpty = localDatasource.loginDataIsEmpty;

      if (loginDataEmpty) {
        emit(OnboardingInitUnauthenticated());
      } else {
        emit(OnboardingInitAuthenticated());
      }
    } catch (e) {
      emit(OnboardingInitFailure(message: e.toString()));
    }
  }
}
