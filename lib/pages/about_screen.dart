import 'dart:async';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:material_ui/material_ui.dart';

import 'splash_screen.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const SplashScreen()),
      );
    });
    super.initState();
  }

  static const colorizeColors = [
    Colors.purple,
    Colors.blue,
    Colors.yellow,
    Colors.red,
  ];

  static const colorizeTextStyle = TextStyle(
    fontSize: 24.0,
    fontFamily: 'Horizon',
  );
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          AnimatedTextKit(
            animatedTexts: <AnimatedText>[
              ColorizeAnimatedText(
                'Intellectual Coding',
                textStyle: colorizeTextStyle,
                colors: colorizeColors,
              ),
              // WavyAnimatedText(
              //   'www.intellectualcoding.com',
              //   textStyle: const TextStyle(fontSize: 24.0, color: Colors.blue),
              // ),
            ],
            isRepeatingAnimation: false,
            onTap: () {},
          ),
        ],
      ),
    ),
  );
}
