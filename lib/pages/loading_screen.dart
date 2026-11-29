import 'package:material_ui/material_ui.dart';

import '/widget/options/medium_screen.dart';
import '/widget/options/responsive.dart';
import '/widget/options/small_screen.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: const Center(
      child: ResponsiveWidget(
        mediumScreen: MediumScreen(),
        smallScreen: SmallScreen(),
      ),
    ),
  );
}
