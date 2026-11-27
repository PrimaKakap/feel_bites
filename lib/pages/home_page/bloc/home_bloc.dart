//lib/pages/home_page/bloc/home_bloc.dart
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feeling_bite/components/character/interactive_waifu.dart';
import 'package:feeling_bite/data/database/database_helper.dart';
import 'package:feeling_bite/pages/home_page/bloc/home_event.dart';
import 'package:feeling_bite/pages/home_page/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final DatabaseHelper databaseHelper;
  Timer? _expressionTimer;

  HomeBloc({required this.databaseHelper}) : super(const HomeState()) {
    on<LoadHighestScore>(_onLoadHighestScore);
    on<TapWaifu>(_onTapWaifu);
    on<PetWaifu>(_onPetWaifu);
    on<EndPetWaifu>(_onEndPetWaifu);
    on<ResetWaifuExpression>(_onResetWaifuExpression);
  }

  Future<void> _onLoadHighestScore(
    LoadHighestScore event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final score = await databaseHelper.getHighestScore();
    emit(state.copyWith(highestScore: score, isLoading: false));
  }

  void _onTapWaifu(
    TapWaifu event,
    Emitter<HomeState> emit,
  ) {
    // Abaikan input saat cutscene rage 4 detik sedang berlangsung
    if (state.isRageMode) return;

    _expressionTimer?.cancel();
    final nextTapCount = state.shockTapCount + 1;

    // 1. Tap ke-20: Rage Mode (4 detik)
    if (nextTapCount >= 20) {
      emit(state.copyWith(
        waifuExpression: WaifuExpression.kematian,
        shockTapCount: 0,
        clearDialog: true,
        isRageMode: true,
      ));

      _expressionTimer = Timer(const Duration(seconds: 4), () {
        add(const ResetWaifuExpression());
      });
      return;
    }

    // 2. Tap ke-15 sampai 19: "Aku marah lho" (tunggu 2 detik)
    if (nextTapCount >= 15) {
      final isFirstTrigger = nextTapCount == 15;
      emit(state.copyWith(
        waifuExpression: WaifuExpression.shock,
        shockTapCount: nextTapCount,
        dialogText: 'Aku marah lho',
      ));

      _expressionTimer = Timer(const Duration(seconds: 2), () {
        add(const ResetWaifuExpression());
      });
      if (isFirstTrigger) return;
      return;
    }

    // 3. Tap ke-10 sampai 14: "Berhenti ga?" (tunggu 2 detik)
    if (nextTapCount >= 10) {
      emit(state.copyWith(
        waifuExpression: WaifuExpression.shock,
        shockTapCount: nextTapCount,
        dialogText: 'Berhenti ga?',
      ));

      _expressionTimer = Timer(const Duration(seconds: 2), () {
        add(const ResetWaifuExpression());
      });
      return;
    }

    // 4. Tap ke-5 sampai 9: "Berhenti menjahiliku" (tunggu 2 detik)
    if (nextTapCount >= 5) {
      emit(state.copyWith(
        waifuExpression: WaifuExpression.shock,
        shockTapCount: nextTapCount,
        dialogText: 'Berhenti menjahiliku',
      ));

      _expressionTimer = Timer(const Duration(seconds: 2), () {
        add(const ResetWaifuExpression());
      });
      return;
    }

    // 5. Tap ke-1 sampai 4: Kaget 1 detik
    emit(state.copyWith(
      waifuExpression: WaifuExpression.shock,
      shockTapCount: nextTapCount,
      clearDialog: true,
    ));

    _expressionTimer = Timer(const Duration(seconds: 1), () {
      add(const ResetWaifuExpression());
    });
  }

  void _onPetWaifu(
    PetWaifu event,
    Emitter<HomeState> emit,
  ) {
    if (state.isRageMode) return;

    _expressionTimer?.cancel();
    emit(state.copyWith(
      waifuExpression: WaifuExpression.blush,
      shockTapCount: 0,
      clearDialog: true,
    ));
  }

  void _onEndPetWaifu(
    EndPetWaifu event,
    Emitter<HomeState> emit,
  ) {
    if (state.isRageMode) return;

    _expressionTimer?.cancel();
    _expressionTimer = Timer(const Duration(milliseconds: 1200), () {
      add(const ResetWaifuExpression());
    });
  }

  void _onResetWaifuExpression(
    ResetWaifuExpression event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(
      waifuExpression: WaifuExpression.netral,
      shockTapCount: 0,
      clearDialog: true,
      isRageMode: false,
    ));
  }

  @override
  Future<void> close() {
    _expressionTimer?.cancel();
    return super.close();
  }
}