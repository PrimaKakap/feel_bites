//lib/pages/home_page/bloc/home_state.dart
import 'package:equatable/equatable.dart';
import 'package:feeling_bite/components/character/interactive_waifu.dart';

class HomeState extends Equatable {
  final int highestScore;
  final bool isLoading;
  final WaifuExpression waifuExpression;
  final int shockTapCount;
  final String? dialogText;
  final bool isRageMode;

  const HomeState({
    this.highestScore = 0,
    this.isLoading = true,
    this.waifuExpression = WaifuExpression.netral,
    this.shockTapCount = 0,
    this.dialogText,
    this.isRageMode = false,
  });

  HomeState copyWith({
    int? highestScore,
    bool? isLoading,
    WaifuExpression? waifuExpression,
    int? shockTapCount,
    String? dialogText,
    bool clearDialog = false,
    bool? isRageMode,
  }) {
    return HomeState(
      highestScore: highestScore ?? this.highestScore,
      isLoading: isLoading ?? this.isLoading,
      waifuExpression: waifuExpression ?? this.waifuExpression,
      shockTapCount: shockTapCount ?? this.shockTapCount,
      dialogText: clearDialog ? null : (dialogText ?? this.dialogText),
      isRageMode: isRageMode ?? this.isRageMode,
    );
  }

  @override
  List<Object?> get props => [
        highestScore,
        isLoading,
        waifuExpression,
        shockTapCount,
        dialogText,
        isRageMode,
      ];
}