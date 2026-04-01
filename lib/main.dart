import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/app.dart';
import 'package:fotmob_clone/core/di/injection_container.dart';
import 'package:fotmob_clone/core/storage/hive_service.dart';
import 'package:fotmob_clone/shared/bloc/app_bloc_observer.dart';
import 'package:talker/talker.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Init Hive
  await HiveService.init();

  // Setup DI
  await configureDependencies();

  // Setup BLoC observer
  Bloc.observer = AppBlocObserver(sl<Talker>());

  runApp(const App());
}
