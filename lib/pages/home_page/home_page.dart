//lib/pages/home_page/home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feeling_bite/components/buttons/primary_pixel_button.dart';
import 'package:feeling_bite/components/cards/game_panel_card.dart';
import 'package:feeling_bite/components/character/interactive_waifu.dart';
import 'package:feeling_bite/components/dialogs/pixel_dialog.dart';
import 'package:feeling_bite/components/dialogs/waifu_speech_bubble.dart';
import 'package:feeling_bite/constants/colors.dart';
import 'package:feeling_bite/constants/font.dart';
import 'package:feeling_bite/pages/home_page/bloc/home_bloc.dart';
import 'package:feeling_bite/pages/home_page/bloc/home_event.dart';
import 'package:feeling_bite/pages/home_page/bloc/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final topPadding = MediaQuery.of(context).padding.top;

    final double tableBaseHeight = screenHeight * 0.185;
    final double tableBottomOffset = (screenHeight * 0.13) - 105;

    // Ukuran normal (500x500 -> rasio 1:1) vs Rage mode (500x732 -> rasio 1:1.464)
    final double normalWaifuSize = screenWidth * 0.78;
    final double rageWaifuWidth = screenWidth * 0.90;
    final double rageWaifuHeight = rageWaifuWidth * (732 / 500);

    return Scaffold(
      backgroundColor: AppColors.tableBaseBrown,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          final isRage = state.isRageMode;

          return Stack(
            children: [
              // 1. Background Ruangan atau Gradasi Hitam-ke-Putih saat Rage Mode
              Positioned.fill(
                child: isRage
                    ? Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.rageBgTopBlack,
                              AppColors.rageBgBottomWhite,
                            ],
                          ),
                        ),
                      )
                    : Image.asset(
                        'assets/images/background.png',
                        fit: BoxFit.cover,
                      ),
              ),

              // 2. Panel Utama (Ungu saat normal, Hitam saat rage)
              Positioned(
                top: topPadding + 38,
                left: 16,
                right: 16,
                bottom: tableBaseHeight + 65,
                child: GamePanelCard(
                  backgroundColor:
                      isRage ? AppColors.rageCardBlack : AppColors.cardPurple,
                  padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                  child: Column(
                    children: [
                      PixelStrokeText(
                        text: 'Feeling Bite',
                        fontSize: 33,
                        fillColor: isRage
                            ? AppColors.rageTitleFillDark
                            : AppColors.textWhite,
                        strokeColor: isRage
                            ? AppColors.rageTextRed
                            : AppColors.titleOutlinePink,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        state.isLoading
                            ? 'Highest Score: ...'
                            : 'Highest Score: ${state.highestScore} Hari',
                        style: AppFonts.subtitleStyle(fontSize: 14).copyWith(
                          color: isRage
                              ? AppColors.rageTextRed
                              : AppColors.textWhite,
                        ),
                      ),
                      const SizedBox(height: 22),
                      Image.asset(
                        'assets/images/peach.png',
                        width: 68,
                        height: 68,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 24),
                      PrimaryPixelButton(
                        label: isRage ? '' : 'Main',
                        onPressed: () {
                          if (isRage) return;
                          PixelDialog.show(
                            context,
                            title: 'Mulai Game',
                            message:
                                'Halaman gameplay siap dibuat pada langkah berikutnya!',
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // 3. Karakter Waifu (Normal 500x500 atau Kematian 500x732)
              Positioned(
                left: 0,
                right: 0,
                bottom: isRage ? tableBaseHeight + 22 : tableBaseHeight + 48,
                child: Center(
                  child: isRage
                      ? InteractiveWaifu(
                          expression: state.waifuExpression,
                          width: rageWaifuWidth,
                          height: rageWaifuHeight,
                        )
                      : SizedBox(
                          width: normalWaifuSize * 0.82,
                          height: normalWaifuSize * 0.76,
                          child: OverflowBox(
                            maxWidth: normalWaifuSize,
                            maxHeight: normalWaifuSize,
                            alignment: Alignment.bottomCenter,
                            child: InteractiveWaifu(
                              expression: state.waifuExpression,
                              width: normalWaifuSize,
                              height: normalWaifuSize,
                              onTap: () => context
                                  .read<HomeBloc>()
                                  .add(const TapWaifu()),
                              onPet: () => context
                                  .read<HomeBloc>()
                                  .add(const PetWaifu()),
                              onPetEnd: () => context
                                  .read<HomeBloc>()
                                  .add(const EndPetWaifu()),
                            ),
                          ),
                        ),
                ),
              ),

              // 4. Balon Dialog Keluhan (Tap ke-5, ke-10, ke-15)
              if (state.dialogText != null && !isRage)
                Positioned(
                  right: 26,
                  bottom: tableBaseHeight + (normalWaifuSize * 0.56),
                  child: WaifuSpeechBubble(text: state.dialogText!),
                ),

              // 5. Dasar Cokelat Gelap di Bawah Meja
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: tableBaseHeight,
                child: Container(color: AppColors.tableBaseBrown),
              ),

              // 6. Meja Kayu (Normal atau Meja Rusak saat Rage Mode)
              Positioned(
                left: 0,
                right: 0,
                bottom: tableBottomOffset,
                child: Image.asset(
                  isRage
                      ? 'assets/images/meja_rusak.png'
                      : 'assets/images/meja.png',
                  width: screenWidth,
                  height: screenWidth * 0.84,
                  fit: BoxFit.fill,
                  gaplessPlayback: true,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}