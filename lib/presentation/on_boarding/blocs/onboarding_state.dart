part of 'onboarding_bloc.dart';

class OnboardingState extends Equatable {
  const OnboardingState();

  @override
  List<Object> get props => [];
}

class OnboardingInitial extends OnboardingState {}

class OnboardingInitFailure extends OnboardingState {
  final String message;

  const OnboardingInitFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class OnboardingInitAuthenticated extends OnboardingState {}

class OnboardingInitUnauthenticated extends OnboardingState {}
