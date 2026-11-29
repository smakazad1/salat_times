import 'package:material_ui/material_ui.dart';

import '../../pages/home.dart';

class MediumScreen extends StatelessWidget {
  const MediumScreen({super.key});

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      Expanded(child: Container(color: Colors.white)),
      Home(),
      Expanded(child: Container(color: Colors.white)),
    ],
  );
}
