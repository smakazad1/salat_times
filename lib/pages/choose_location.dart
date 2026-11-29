import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'loading_screen.dart';
import '/database/database.dart';
import '/database/model.dart';
import '/services/class_services.dart';

class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  List<Time> location = <Time>[];
  String selectedLocation = '';

  void setupLocation() async {
    List<Location> customLoc = <Location>[];
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      customLoc = await TimeDatabase().readAllLocations().whenComplete(
        () => setState(() {}),
      );
    } else {
      customLoc = await TimeDatabase().readLocations().whenComplete(
        () => setState(() {}),
      );
    }
    location = <Time>[
      for (int i = 0; i < customLoc.length; i++)
        Time(
          id: customLoc[i].id,
          loc: customLoc[i].loc,
          url: customLoc[i].url,
          flg: customLoc[i].flg,
          act: customLoc[i].act == 1,
        ),
    ];
    for (int i = 0; i < location.length; i++) {
      if (location[i].act) {
        selectedLocation = location[i].loc!;
      }
    }
  }

  void updateLocation(int index) {
    final navigator = Navigator.of(context);
    navigator.push(MaterialPageRoute(builder: (_) => const LoadingScreen()));
    Time instance = location[index];
    navigator.pop();
    _popToTimes(instance);
  }

  void _popToTimes(Time instance) => Navigator.pop(context, {
    'id': instance.id,
    'location': instance.loc,
    'url': instance.url,
    'flag': instance.flg,
    'act': instance.act,
  });

  @override
  void initState() {
    setupLocation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    double width;
    bool option;
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      width = MediaQuery.of(context).size.width;
      option = true;
    } else {
      width = MediaQuery.of(context).size.height;
      option = false;
    }
    return option
        ? Scaffold(
            backgroundColor: Colors.grey[200],
            body: ListView.separated(
              shrinkWrap: true,
              itemCount: location.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = location[index].loc!;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 1.0,
                    horizontal: 4.0,
                  ),
                  child: Card(
                    child: Row(
                      children: <Widget>[
                        const SizedBox(height: 55, width: 15),
                        CircleAvatar(
                          backgroundImage: AssetImage(
                            'assets/${location[index].flg}',
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Text(
                            item,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        RadioMenuButton<String>(
                          value: item,
                          groupValue: selectedLocation,
                          onChanged: (value) {
                            updateLocation(index);
                            selectedLocation = value!;
                            setState(() {});
                          },
                          child: const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        : Column(
            children: <Widget>[
              Expanded(child: Container(color: Colors.white)),
              SizedBox(
                width: width,
                height: height,
                child: SafeArea(
                  child: Column(
                    children: <Widget>[
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: <Widget>[
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: location.length,
                                itemBuilder: (context, index) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 1.0,
                                    horizontal: 4.0,
                                  ),
                                  child: Card(
                                    child: ListTile(
                                      onTap: () => updateLocation(index),
                                      title: Text(location[index].loc!),
                                      leading: CircleAvatar(
                                        backgroundImage: AssetImage(
                                          'assets/${location[index].flg}',
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(child: Container(color: Colors.white)),
            ],
          );
  }
}
