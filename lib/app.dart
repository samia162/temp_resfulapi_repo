import 'package:intro_to_state_management/timer/view/timer_page.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Timer',
      theme: ThemeData(
        colorScheme: const .light(primary: .fromRGBO(72, 74, 126, 1)),
      ),
      home: const TimerPage(),
    );
  }
}
