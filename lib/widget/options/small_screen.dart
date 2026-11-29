import 'package:material_ui/material_ui.dart';

import '../../pages/home.dart';

class SmallScreen extends StatelessWidget {
  const SmallScreen({super.key});

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      Expanded(child: Container(color: Colors.white)),
      Home(),
      Expanded(child: Container(color: Colors.white)),
    ],
  );
}
