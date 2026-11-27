//lib/pages/home_page/bloc/home_event.dart
import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class LoadHighestScore extends HomeEvent {
  const LoadHighestScore();
}

class TapWaifu extends HomeEvent {
  const TapWaifu();
}

class PetWaifu extends HomeEvent {
  const PetWaifu();
}

class EndPetWaifu extends HomeEvent {
  const EndPetWaifu();
}

class ResetWaifuExpression extends HomeEvent {
  const ResetWaifuExpression();
}