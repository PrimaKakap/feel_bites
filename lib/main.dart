//lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feeling_bite/constants/colors.dart';
import 'package:feeling_bite/data/database/database_helper.dart';
import 'package:feeling_bite/pages/home_page/bloc/home_bloc.dart';
import 'package:feeling_bite/pages/home_page/bloc/home_event.dart';
import 'package:feeling_bite/pages/home_page/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi SQLite sebelum aplikasi berjalan
  final dbHelper = DatabaseHelper.instance;
  await dbHelper.database;

  runApp(FeelingBiteApp(databaseHelper: dbHelper));
}

class FeelingBiteApp extends StatelessWidget {
  final DatabaseHelper databaseHelper;

  const FeelingBiteApp({
    super.key,
    required this.databaseHelper,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Feeling Bite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.tableBaseBrown,
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => HomeBloc(databaseHelper: databaseHelper)
          ..add(const LoadHighestScore()),
        child: const HomePage(),
      ),
    );
  }
}