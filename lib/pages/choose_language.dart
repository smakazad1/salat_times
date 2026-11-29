import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'loading_screen.dart';
import '/database/database.dart';
import '/database/model.dart';
import '/services/class_services.dart';

class ChooseLanguage extends StatefulWidget {
  const ChooseLanguage({super.key});

  @override
  State<ChooseLanguage> createState() => _ChooseLanguageState();
}

class _ChooseLanguageState extends State<ChooseLanguage> {
  List<Lang> language = <Lang>[];
  String selectedLanguage = '';

  void setupLanguage() async {
    List<Language> customLan = <Language>[];
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      customLan = await TimeDatabase().readAllLanguages().whenComplete(
        () => setState(() {}),
      );
    } else {
      customLan = await TimeDatabase().readLanguages().whenComplete(
        () => setState(() {}),
      );
    }
    language = <Lang>[
      for (int i = 0; i < customLan.length; i++)
        Lang(
          id: customLan[i].id,
          lan: customLan[i].lan,
          title: customLan[i].title,
          pic: customLan[i].pic,
          act: customLan[i].act == 1,
        ),
    ];
    for (int i = 0; i < language.length; i++) {
      if (language[i].act) {
        selectedLanguage = language[i].title!;
      }
    }
  }

  void updateLanguage(int index) {
    final navigator = Navigator.of(context);
    navigator.push(MaterialPageRoute(builder: (_) => const LoadingScreen()));
    Lang instance = language[index];
    navigator.pop();
    _popToTimes(instance);
  }

  void _popToTimes(Lang instance) => Navigator.pop(context, {
    'id': instance.id,
    'language': instance.lan,
    'title': instance.title,
  });

  @override
  void initState() {
    setupLanguage();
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
              itemCount: language.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = language[index].title!;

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
                            'assets/${language[index].pic}',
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
                          groupValue: selectedLanguage,
                          onChanged: (value) {
                            updateLanguage(index);
                            selectedLanguage = value!;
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
                                itemCount: language.length,
                                itemBuilder: (context, index) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 1.0,
                                    horizontal: 4.0,
                                  ),
                                  child: Card(
                                    child: ListTile(
                                      onTap: () {
                                        updateLanguage(index);
                                      },
                                      title: Text(language[index].title!),
                                      leading: CircleAvatar(
                                        backgroundImage: AssetImage(
                                          'assets/${language[index].pic}',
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
