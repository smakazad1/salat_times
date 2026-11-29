import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '/database/database.dart';
import '/database/model.dart';
import '/services/class_services.dart';
import '/services/method_services.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  DateTime now = DateTime.now();
  String? day;
  PrayerTimes? prayerTimes;
  AppLanguage? appLanguage;
  Location? location;
  String loc = '';
  String lan = '';
  int remindex = -1;
  String status = '';
  String timeStat = '';
  bool currentStat = false;
  String sehriftar = '';
  String timeSehriftar = '';
  bool sehiftaStat = false;
  String defloc = '';
  String deflan = '';

  List<Map<String, dynamic>> prayerTime = [];

  Map data = {};

  DateTime? selectedDate;

  @override
  void initState() {
    setupDefault();
    setState(() {});
    Timer.periodic(const Duration(seconds: 1), (_) {
      now = now.add(const Duration(seconds: 1));
      setupAppLanguage();
      setupPrayerTimes();
      if (!mounted) return;
      setState(() {});
    });
    super.initState();
  }

  void setupDefault() async {
    Location? location;
    Language? language;
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      location = await TimeDatabase().readLocation();
      language = await TimeDatabase().readLanguage();
    } else {
      location = await TimeDatabase().readDefaultLocation();
      language = await TimeDatabase().readDefaultLanguage();
    }
    defloc = location.loc;
    deflan = language.lan;
    Time instance = Time(
      loc: location.loc,
      url: location.url,
      flg: location.flg,
      act: location.act == 1,
    );
    await instance.getTime();
    final String dateTime = instance.dateTime.toString();
    now = DateTime.parse(dateTime);
  }

  void setupLocation() async {
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      await TimeDatabase().locationUpdate(data['id'] as int);
    }
    loc = data['location'];
    Time instance = Time(
      loc: data['location'],
      url: data['url'],
      flg: data['flag'],
      act: data['act'] == '1',
    );
    await instance.getTime();
    final String dateTime = instance.dateTime.toString();
    now = DateTime.parse(dateTime);
  }

  void setupLanguage() async {
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      await TimeDatabase().languageUpdate(data['id'] as int);
    }
    lan = data['language'];
  }

  void setupAppLanguage() async {
    if (loc == '') {
      loc = defloc;
    }
    if (lan == '') {
      lan = deflan;
    }
    appLanguage = await TimeDatabase().readStoreAppLanguage(lan);
  }

  void setupPrayerTimes() async {
    String dateStr = '';
    if (selectedDate != null) {
      prayerTimes = await TimeDatabase().readStorePrayerTimes(
        DateFormat('MM/dd').format(selectedDate!),
        loc,
      );
      dateStr = DateFormat('yyyy/MM/dd').format(selectedDate!);
    } else {
      prayerTimes = await TimeDatabase().readStorePrayerTimes(
        DateFormat('MM/dd').format(now),
        loc,
      );
      dateStr = DateFormat('yyyy/').format(now) + prayerTimes!.date;
    }
    final String date = dateStr;
    SalatTimes instance = SalatTimes();
    day = instance.formattedDate(now, date);
    final String end = prayerTimes?.end ?? '';
    final String haram = prayerTimes?.haram ?? '';
    final String zuhr = prayerTimes?.zuhr ?? '';
    prayerTime = [
      {
        'name': appLanguage?.sehri ?? '',
        'status': appLanguage?.ishaend ?? '',
        'sehri': appLanguage?.sehriend ?? '',
        'time': prayerTimes?.sehri ?? '',
        'current': true,
      },
      {
        'name': appLanguage?.fajr ?? '',
        'time': prayerTimes?.fajr ?? '',
        'current': false,
      },
      {
        'name': appLanguage?.sunrise ?? '',
        'status': appLanguage?.fajrend ?? '',
        'time': prayerTimes?.sunrise ?? '',
        'current': true,
      },
      {
        'name': appLanguage?.haram ?? '',
        'time': prayerTimes?.haram ?? '',
        'ampm': int.parse(haram.split(':')[0]) == 11 ? 'AM' : 'PM',
        'current': false,
      },
      {
        'name': appLanguage?.zuhr ?? '',
        'time': prayerTimes?.zuhr ?? '',
        'ampm': int.parse(zuhr.split(':')[0]) == 11 ? 'AM' : 'PM',
        'current': false,
      },
      {
        'name': appLanguage?.asr ?? '',
        'status': appLanguage?.zuhrend ?? '',
        'time': prayerTimes?.asr ?? '',
        'ampm': 'PM',
        'current': true,
      },
      {
        'name': appLanguage?.sunset ?? '',
        'status': appLanguage?.asrend ?? '',
        'time': prayerTimes?.sunset ?? '',
        'ampm': 'PM',
        'current': true,
      },
      {
        'name': appLanguage?.magrib ?? '',
        'status': appLanguage?.iftarend ?? '',
        'time': prayerTimes?.magrib ?? '',
        'ampm': 'PM',
        'current': false,
      },
      {
        'name': appLanguage?.isha ?? '',
        'status': appLanguage?.magribend ?? '',
        'time': prayerTimes?.isha ?? '',
        'ampm': 'PM',
        'current': true,
      },
      {
        'name': appLanguage?.ishraq ?? '',
        'time': prayerTimes?.ishraq ?? '',
        'current': false,
      },
      {
        'name': appLanguage?.chast ?? '',
        'time': prayerTimes?.chast ?? '',
        'current': false,
      },
      {
        'name': appLanguage?.end ?? '',
        'time': prayerTimes?.end ?? '',
        'ampm': int.parse(end.split(':')[0]) == 11 ? 'AM' : 'PM',
        'current': false,
      },
    ];
    if (selectedDate != null) {
      currentStat = false;
      sehiftaStat = false;
      status = '';
      sehriftar = '';
      return;
    }
    final item = prayerTime[0];
    instance.appStatus(item, date);
    final targetTime = instance.targetTime!;
    final sehriTime = instance.sehriTime!;
    sehriftar = instance.sehriftar!;
    status = instance.status!;
    currentStat = instance.currentStat!;

    if (currentStat && now.isBefore(targetTime) && now.isBefore(sehriTime)) {
      sehiftaStat = false;
      timeStat = timeCalculation(now, targetTime);
      return;
    } else if (now.isBefore(targetTime) && now.isAfter(sehriTime)) {
      currentStat = false;
      sehiftaStat = true;
      timeSehriftar = timeCalculation(now, targetTime);
      return;
    } else {
      sehiftaStat = false;
    }

    for (int index = 1; index < prayerTime.length; index++) {
      final item = prayerTime[index];
      final String time = item['time'] ?? '';
      instance.appStatus(item, date);
      final targetTime = instance.targetTime!;

      sehiftaStat = false;
      currentStat = instance.currentStat!;
      status = instance.status!;

      DateTime bufferTime = now;
      DateTime sunsetTime = now;
      DateTime iftarTime = now;
      if (time == prayerTimes?.asr) {
        final item = prayerTime[index + 2];
        instance.appStatus(item, date);
        iftarTime = instance.targetTime!;
        bufferTime = instance.bufferTime!;
        sehriftar = instance.sehriftar!;
        sehiftaStat = instance.currentStat!;
        final itemiftar = prayerTime[index + 1];
        instance.appStatus(itemiftar, date);
        sunsetTime = instance.targetTime!;
      }

      if (now.isAfter(bufferTime) && now.isBefore(iftarTime)) {
        sehiftaStat = true;
        status = prayerTime[index + 1]['status'] ?? '';
      }

      DateTime startTime = now;
      if (index > 0) {
        final item = prayerTime[index - 1];
        instance.appStatus(item, date);
        startTime = instance.targetTime!;
      }

      if (currentStat && now.isBefore(targetTime) && now.isAfter(startTime)) {
        timeStat = timeCalculation(now, targetTime);
        return;
      } else if (sehiftaStat &&
          now.isBefore(iftarTime) &&
          now.isAfter(sunsetTime)) {
        currentStat = false;
        status = '';
        timeSehriftar = timeCalculation(now, iftarTime);
        return;
      } else if (sehiftaStat &&
          now.isBefore(iftarTime) &&
          now.isAfter(bufferTime)) {
        timeSehriftar = timeCalculation(now, iftarTime);
        timeStat = timeCalculation(now, sunsetTime);
        return;
      } else {
        currentStat = item['current'];
      }
    }

    for (int index = 1; index < prayerTime.length; index++) {
      final item = prayerTime[index];
      instance.appStatus(item, date);
      final String time = item['time'] ?? '';
      DateTime startTime = instance.targetTime!;

      if (time == prayerTimes?.isha) {
        remindex = index;
        DateTime nextDay = now.add(const Duration(days: 1));
        final String date = DateFormat('yyyy/MM/dd').format(nextDay);
        final String time = prayerTimes?.sehri ?? '';
        final String dateTime = '$date $time AM';
        currentStat = true;
        DateTime targetTime = DateFormat('yyyy/MM/dd hh:mm a').parse(dateTime);
        status = prayerTime[0]['status'] ?? '';

        if (currentStat && now.isBefore(targetTime) && now.isAfter(startTime)) {
          timeStat = timeCalculation(now, targetTime);
          return;
        }
      } else {
        status = '';
        currentStat = false;
      }
    }
  }

  String timeCalculation(DateTime now, DateTime targetTime) {
    Duration duration = targetTime.difference(now);

    return '${duration.inHours.toString().padLeft(2, '0')}:'
        '${(duration.inMinutes % 60).toString().padLeft(2, '0')}:'
        '${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFFF73E84), // Header background
              onPrimary: Colors.white, // Header text
              onSurface: Colors.black87, // Calendar text
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: Color(0xFFF73E84)),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final double scrSize = MediaQuery.of(context).size.width;
    final bool isSmall = scrSize < 600;
    double width;
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      width = MediaQuery.of(context).size.width;
    } else {
      width = MediaQuery.of(context).size.height;
    }
    final screenWidth = width;

    double nameFontSize = (screenWidth * 0.055).clamp(14.0, 32.0);
    double timeFontSize = (screenWidth * 0.060).clamp(14.0, 36.0);
    return Column(
      children: <Widget>[
        Expanded(child: Container(color: Colors.white)),
        Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/bg.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: <Widget>[
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: <Widget>[
                        // ================= HEADER =================
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          child: Column(
                            children: <Widget>[
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  Image.asset('assets/logo.png', height: 70),
                                  const SizedBox(width: 10),
                                  Flexible(
                                    child: isSmall
                                        ? FittedBox(
                                            fit: BoxFit.fitWidth,
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              appLanguage?.title ?? '',
                                              maxLines: 1,
                                              style: TextStyle(
                                                color: Color(0xFF001A4D),
                                                fontSize: 36,
                                                fontWeight: FontWeight.w500,
                                                letterSpacing: 1.5,
                                              ),
                                            ),
                                          )
                                        : Text(
                                            appLanguage?.title ?? '',
                                            maxLines: 1,
                                            style: TextStyle(
                                              color: Color(0xFF001A4D),
                                              fontSize: 36,
                                              fontWeight: FontWeight.w500,
                                              letterSpacing: 1.5,
                                            ),
                                          ),
                                  ),
                                ],
                              ),
                              Text(
                                prayerTimes?.loc ?? '',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                ),
                              ),
                              Text(
                                day!,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ================= CURRENT STATUS =================
                        if (sehiftaStat)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 6,
                            ),
                            child: Column(
                              children: <Widget>[
                                RichText(
                                  text: TextSpan(
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: sehriftar,
                                        style: const TextStyle(
                                          color: Color(0xFF001A4D),
                                          fontSize: 18,
                                        ),
                                      ),
                                      TextSpan(
                                        text: timeSehriftar,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                        if (currentStat)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 6,
                            ),
                            child: Column(
                              children: <Widget>[
                                RichText(
                                  text: TextSpan(
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: status,
                                        style: const TextStyle(
                                          color: Color(0xFF001A4D),
                                          fontSize: 18,
                                        ),
                                      ),
                                      TextSpan(
                                        text: timeStat,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                        ),
                                      ),
                                      TextSpan(
                                        text: appLanguage?.por ?? '',
                                        style: const TextStyle(
                                          color: Color(0xFF001A4D),
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // ================= PRAYER LIST =================
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: prayerTime.length,
                          itemBuilder: (context, index) {
                            final item = prayerTime[index];

                            // later status
                            final laterStatus = index == remindex
                                ? prayerTime[0]['status']
                                : index < item.length + 4
                                ? prayerTime[index + 1]['status']
                                : null;

                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 22,
                                vertical: 12,
                              ),
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Color(0x26FFFFFF)),
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Text(
                                      item['name'],
                                      style: TextStyle(
                                        color: status == laterStatus
                                            ? Colors.red
                                            : const Color(0xFF001A4D),
                                        fontSize: nameFontSize,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    item['time'],
                                    style: TextStyle(
                                      color: status == laterStatus
                                          ? Colors.red
                                          : Colors.white,
                                      fontSize: timeFontSize,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // ================= BOTTOM NAV =================
                Container(
                  height: 80,
                  width: width,
                  color: const Color(0xFF001A4D),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      Expanded(
                        child: BottomItem(
                          icon: Icons.access_time,
                          title: appLanguage?.prt ?? '',
                          onPressed: () async {
                            Navigator.pop(context);
                            Navigator.pushNamed(context, '/default');
                          },
                        ),
                      ),
                      Expanded(
                        child: BottomItem(
                          icon: Icons.location_on,
                          title: appLanguage?.cngloc ?? '',
                          onPressed: () async {
                            final result = await Navigator.pushNamed(
                              context,
                              '/location',
                            );

                            if (result != null && context.mounted) {
                              data = Map<String, dynamic>.from(result as Map);
                              setupLocation();
                              setState(() {});
                            }
                          },
                        ),
                      ),
                      Expanded(
                        child: BottomItem(
                          icon: Icons.language,
                          title: appLanguage?.cnglan ?? '',
                          onPressed: () async {
                            final result = await Navigator.pushNamed(
                              context,
                              '/language',
                            );

                            if (result != null && context.mounted) {
                              data = Map<String, dynamic>.from(result as Map);
                              setupLanguage();
                              setState(() {});
                            }
                          },
                        ),
                      ),
                      Expanded(
                        child: BottomItem(
                          icon: Icons.calendar_month,
                          title: appLanguage?.cal ?? '',
                          onPressed: () => _selectDate(context),
                        ),
                      ),
                    ],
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

class BottomItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onPressed;

  const BottomItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: onPressed,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 4),
        Flexible(
          child: Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
      ],
    ),
  );
}
