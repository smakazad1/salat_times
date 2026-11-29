import 'package:material_ui/material_ui.dart';

const int smallScreenSize = 500;

class ResponsiveWidget extends StatelessWidget {
  final Widget mediumScreen;
  final Widget smallScreen;

  const ResponsiveWidget({
    super.key,
    required this.mediumScreen,
    required this.smallScreen,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (constraints.maxWidth > smallScreenSize) {
        return mediumScreen;
      } else {
        return smallScreen;
      }
    },
  );
}
