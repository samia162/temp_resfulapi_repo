import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:intro_to_state_management/app.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    debugPrint('${bloc.runtimeType} $change');
  }
}

void main() {
  Bloc.observer = AppBlocObserver();
  runApp(const App());
}
