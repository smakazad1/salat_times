const String tableLocation = 'Location';
const String tableLanguage = 'Language';

class LocationFields {
  static final List<String> values = [id, loc, url, flg, act];

  static const String id = 'id';
  static const String loc = "loc";
  static const String url = "url";
  static const String flg = "flg";
  static const String act = "act";
}

class Location {
  final int? id;
  final String loc;
  final String url;
  final String flg;
  final int? act;

  const Location({
    this.id,
    required this.loc,
    required this.url,
    required this.flg,
    this.act,
  });

  Location copy({int? id, String? loc, String? url, String? flg, int? act}) =>
      Location(
        id: id ?? this.id,
        loc: loc ?? this.loc,
        url: url ?? this.url,
        flg: flg ?? this.flg,
        act: act ?? this.act,
      );

  Location.fromMap(Map<String, dynamic> result)
    : id = result["id"],
      loc = result["loc"],
      url = result["url"],
      flg = result["flg"],
      act = result["act"];
  Map<String, Object> toMap() {
    return {'id': id!, 'loc': loc, 'url': url, 'flg': flg, 'act': act!};
  }

  static Location fromJson(Map<String, Object?> json) => Location(
    id: json[LocationFields.id] as int?,
    loc: json[LocationFields.loc] as String,
    url: json[LocationFields.url] as String,
    flg: json[LocationFields.flg] as String,
    act: json[LocationFields.act] as int?,
  );

  Map<String, Object?> toJson() => {
    LocationFields.id: id,
    LocationFields.loc: loc,
    LocationFields.url: url,
    LocationFields.flg: flg,
    LocationFields.act: act,
  };
}

class LanguageFields {
  static final List<String> values = [id, lan, title, pic, act];

  static const String id = 'id';
  static const String lan = "lan";
  static const String title = "title";
  static const String pic = "pic";
  static const String act = "act";
}

class Language {
  final int? id;
  final String lan;
  final String title;
  final String pic;
  final int? act;

  const Language({
    this.id,
    required this.lan,
    required this.title,
    required this.pic,
    this.act,
  });

  Language copy({int? id, String? lan, String? title, String? pic, int? act}) =>
      Language(
        id: id ?? this.id,
        lan: lan ?? this.lan,
        title: title ?? this.title,
        pic: pic ?? this.pic,
        act: act ?? this.act,
      );

  Language.fromMap(Map<String, dynamic> result)
    : id = result["id"],
      lan = result["lan"],
      title = result["title"],
      pic = result["pic"],
      act = result["act"];
  Map<String, Object> toMap() {
    return {'id': id!, 'lan': lan, 'title': title, 'pic': pic, 'act': act!};
  }

  static Language fromJson(Map<String, Object?> json) => Language(
    id: json[LanguageFields.id] as int?,
    lan: json[LanguageFields.lan] as String,
    title: json[LanguageFields.title] as String,
    pic: json[LanguageFields.pic] as String,
    act: json[LanguageFields.act] as int?,
  );

  Map<String, Object?> toJson() => {
    LanguageFields.id: id,
    LanguageFields.lan: lan,
    LanguageFields.title: title,
    LanguageFields.pic: pic,
    LanguageFields.act: act,
  };
}

class TimeFields {
  static final List<String> values = [
    id,
    date,
    loc,
    sehri,
    fajr,
    sunrise,
    haram,
    zuhr,
    asr,
    sunset,
    magrib,
    isha,
    ishraq,
    chast,
    end,
    act,
  ];

  static const String id = 'id';
  static const String date = "date";
  static const String loc = "loc";
  static const String sehri = "sehri";
  static const String fajr = "fajr";
  static const String sunrise = "sunrise";
  static const String haram = "haram";
  static const String zuhr = "zuhr";
  static const String asr = "asr";
  static const String sunset = "sunset";
  static const String magrib = "magrib";
  static const String isha = "isha";
  static const String ishraq = "ishraq";
  static const String chast = "chast";
  static const String end = "end";
  static const String act = "act";
}

class PrayerTimes {
  final int? id;
  final String date;
  final String loc;
  final String sehri;
  final String fajr;
  final String sunrise;
  final String haram;
  final String zuhr;
  final String asr;
  final String sunset;
  final String magrib;
  final String isha;
  final String ishraq;
  final String chast;
  final String end;
  final int? act;

  const PrayerTimes({
    this.id,
    required this.date,
    required this.loc,
    required this.sehri,
    required this.fajr,
    required this.sunrise,
    required this.haram,
    required this.zuhr,
    required this.asr,
    required this.sunset,
    required this.magrib,
    required this.isha,
    required this.ishraq,
    required this.chast,
    required this.end,
    this.act,
  });

  PrayerTimes copy({
    int? id,
    String? date,
    String? loc,
    String? sehri,
    String? fajr,
    String? sunrise,
    String? haram,
    String? zuhr,
    String? asr,
    String? sunset,
    String? magrib,
    String? isha,
    String? ishraq,
    String? chast,
    String? end,
    int? act,
  }) => PrayerTimes(
    id: id ?? this.id,
    date: date ?? this.date,
    loc: loc ?? this.loc,
    sehri: sehri ?? this.sehri,
    fajr: fajr ?? this.fajr,
    sunrise: sunrise ?? this.sunrise,
    haram: haram ?? this.haram,
    zuhr: zuhr ?? this.zuhr,
    asr: asr ?? this.asr,
    sunset: sunset ?? this.sunset,
    magrib: magrib ?? this.magrib,
    isha: isha ?? this.isha,
    ishraq: ishraq ?? this.ishraq,
    chast: chast ?? this.chast,
    end: end ?? this.end,
    act: act ?? this.act,
  );

  PrayerTimes.fromMap(Map<String, dynamic> result)
    : id = result["id"],
      date = result["date"],
      loc = result["loc"],
      sehri = result["sehri"],
      fajr = result["fajr"],
      sunrise = result["sunrise"],
      haram = result["haram"],
      zuhr = result["zuhr"],
      asr = result["asr"],
      sunset = result["sunset"],
      magrib = result["magrib"],
      isha = result["isha"],
      ishraq = result["ishraq"],
      chast = result["chast"],
      end = result["end"],
      act = result["act"];
  Map<String, Object> toMap() {
    return {
      'id': id!,
      'date': date,
      'loc': loc,
      'sehri': sehri,
      'fajr': fajr,
      'sunrise': sunrise,
      'haram': haram,
      'zuhr': zuhr,
      'asr': asr,
      'sunset': sunset,
      'magrib': magrib,
      'isha': isha,
      'ishraq': ishraq,
      'chast': chast,
      'end': end,
      'act': act!,
    };
  }

  static PrayerTimes fromJson(Map<String, Object?> json) => PrayerTimes(
    id: json[TimeFields.id] as int?,
    date: json[TimeFields.date] as String,
    loc: json[TimeFields.loc] as String,
    sehri: json[TimeFields.sehri] as String,
    fajr: json[TimeFields.fajr] as String,
    sunrise: json[TimeFields.sunrise] as String,
    haram: json[TimeFields.haram] as String,
    zuhr: json[TimeFields.zuhr] as String,
    asr: json[TimeFields.asr] as String,
    sunset: json[TimeFields.sunset] as String,
    magrib: json[TimeFields.magrib] as String,
    isha: json[TimeFields.isha] as String,
    ishraq: json[TimeFields.ishraq] as String,
    chast: json[TimeFields.chast] as String,
    end: json[TimeFields.end] as String,
    act: json[TimeFields.act] as int?,
  );

  Map<String, Object?> toJson() => {
    TimeFields.id: id,
    TimeFields.date: date,
    TimeFields.loc: loc,
    TimeFields.sehri: sehri,
    TimeFields.fajr: fajr,
    TimeFields.sunrise: sunrise,
    TimeFields.haram: haram,
    TimeFields.zuhr: zuhr,
    TimeFields.asr: asr,
    TimeFields.sunset: sunset,
    TimeFields.magrib: magrib,
    TimeFields.isha: isha,
    TimeFields.ishraq: ishraq,
    TimeFields.chast: chast,
    TimeFields.end: end,
    TimeFields.act: act,
  };
}

class LangFields {
  static final List<String> values = [
    id,
    lan,
    title,
    sehri,
    sehriend,
    fajr,
    fajrend,
    sunrise,
    haram,
    zuhr,
    zuhrend,
    asr,
    asrend,
    sunset,
    iftarend,
    magrib,
    magribend,
    isha,
    ishaend,
    ishraq,
    chast,
    end,
    por,
    prt,
    cngloc,
    cnglan,
    cal,
    act,
  ];

  static const String id = 'id';
  static const String lan = "lan";
  static const String title = "title";
  static const String sehri = "sehri";
  static const String sehriend = "sehriend";
  static const String fajr = "fajr";
  static const String fajrend = "fajrend";
  static const String sunrise = "sunrise";
  static const String haram = "haram";
  static const String zuhr = "zuhr";
  static const String zuhrend = "zuhrend";
  static const String asr = "asr";
  static const String asrend = "asrend";
  static const String sunset = "sunset";
  static const String iftarend = "iftarend";
  static const String magrib = "magrib";
  static const String magribend = "magribend";
  static const String isha = "isha";
  static const String ishaend = "ishaend";
  static const String ishraq = "ishraq";
  static const String chast = "chast";
  static const String end = "end";
  static const String por = "por";
  static const String prt = "prt";
  static const String cngloc = "cngloc";
  static const String cnglan = "cnglan";
  static const String cal = "cal";
  static const String act = "act";
}

class AppLanguage {
  final int? id;
  final String lan;
  final String title;
  final String sehri;
  final String sehriend;
  final String fajr;
  final String fajrend;
  final String sunrise;
  final String haram;
  final String zuhr;
  final String zuhrend;
  final String asr;
  final String asrend;
  final String sunset;
  final String iftarend;
  final String magrib;
  final String magribend;
  final String isha;
  final String ishaend;
  final String ishraq;
  final String chast;
  final String end;
  final String por;
  final String prt;
  final String cngloc;
  final String cnglan;
  final String cal;
  final bool? act;

  const AppLanguage({
    this.id,
    required this.lan,
    required this.title,
    required this.sehri,
    required this.sehriend,
    required this.fajr,
    required this.fajrend,
    required this.sunrise,
    required this.haram,
    required this.zuhr,
    required this.zuhrend,
    required this.asr,
    required this.asrend,
    required this.sunset,
    required this.iftarend,
    required this.magrib,
    required this.magribend,
    required this.isha,
    required this.ishaend,
    required this.ishraq,
    required this.chast,
    required this.end,
    required this.por,
    required this.prt,
    required this.cngloc,
    required this.cnglan,
    required this.cal,
    this.act,
  });

  AppLanguage copy({
    int? id,
    String? lan,
    String? title,
    String? sehri,
    String? sehriend,
    String? fajr,
    String? fajrend,
    String? sunrise,
    String? haram,
    String? zuhr,
    String? zuhrend,
    String? asr,
    String? asrend,
    String? sunset,
    String? iftarend,
    String? magrib,
    String? magribend,
    String? isha,
    String? ishaend,
    String? ishraq,
    String? chast,
    String? end,
    String? por,
    String? prt,
    String? cngloc,
    String? cnglan,
    String? cal,
    bool? act,
  }) => AppLanguage(
    id: id ?? this.id,
    lan: lan ?? this.lan,
    title: title ?? this.title,
    sehri: sehri ?? this.sehri,
    sehriend: sehriend ?? this.sehriend,
    fajr: fajr ?? this.fajr,
    fajrend: fajrend ?? this.fajrend,
    sunrise: sunrise ?? this.sunrise,
    haram: haram ?? this.haram,
    zuhr: zuhr ?? this.zuhr,
    zuhrend: zuhrend ?? this.zuhrend,
    asr: asr ?? this.asr,
    asrend: asrend ?? this.asrend,
    sunset: sunset ?? this.sunset,
    iftarend: iftarend ?? this.iftarend,
    magrib: magrib ?? this.magrib,
    magribend: magribend ?? this.magribend,
    isha: isha ?? this.isha,
    ishaend: ishaend ?? this.ishaend,
    ishraq: ishraq ?? this.ishraq,
    chast: chast ?? this.chast,
    end: end ?? this.end,
    por: por ?? this.por,
    prt: prt ?? this.prt,
    cngloc: cngloc ?? this.cngloc,
    cnglan: cnglan ?? this.cnglan,
    cal: cal ?? this.cal,
    act: act ?? this.act,
  );

  AppLanguage.fromMap(Map<String, dynamic> result)
    : id = result["id"],
      lan = result["lan"],
      title = result["title"],
      sehri = result["sehri"],
      sehriend = result["sehriend"],
      fajr = result["fajr"],
      fajrend = result["fajrend"],
      sunrise = result["sunrise"],
      haram = result["haram"],
      zuhr = result["zuhr"],
      zuhrend = result["zuhrend"],
      asr = result["asr"],
      asrend = result["asrend"],
      sunset = result["sunset"],
      iftarend = result["iftarend"],
      magrib = result["magrib"],
      magribend = result["magribend"],
      isha = result["isha"],
      ishaend = result["ishaend"],
      ishraq = result["ishraq"],
      chast = result["chast"],
      end = result["end"],
      por = result["por"],
      prt = result["prt"],
      cngloc = result["cngloc"],
      cnglan = result["cnglan"],
      cal = result["cal"],
      act = result["act"];
  Map<String, Object> toMap() {
    return {
      'id': id!,
      'lan': lan,
      'title': title,
      'sehri': sehri,
      'sehriend': sehriend,
      'fajr': fajr,
      'fajrend': fajrend,
      'sunrise': sunrise,
      'haram': haram,
      'zuhr': zuhr,
      'zuhrend': zuhrend,
      'asr': asr,
      'asrend': asrend,
      'sunset': sunset,
      'iftarend': iftarend,
      'magrib': magrib,
      'magribend': magribend,
      'isha': isha,
      'ishaend': ishaend,
      'ishraq': ishraq,
      'chast': chast,
      'end': end,
      'por': por,
      'prt': prt,
      'cngloc': cngloc,
      'cnglan': cnglan,
      'cal': cal,
      'act': act!,
    };
  }

  static AppLanguage fromJson(Map<String, Object?> json) => AppLanguage(
    id: json[LangFields.id] as int?,
    lan: json[LangFields.lan] as String,
    title: json[LangFields.title] as String,
    sehri: json[LangFields.sehri] as String,
    sehriend: json[LangFields.sehriend] as String,
    fajr: json[LangFields.fajr] as String,
    fajrend: json[LangFields.fajrend] as String,
    sunrise: json[LangFields.sunrise] as String,
    haram: json[LangFields.haram] as String,
    zuhr: json[LangFields.zuhr] as String,
    zuhrend: json[LangFields.zuhrend] as String,
    asr: json[LangFields.asr] as String,
    asrend: json[LangFields.asrend] as String,
    sunset: json[LangFields.sunset] as String,
    iftarend: json[LangFields.iftarend] as String,
    magrib: json[LangFields.magrib] as String,
    magribend: json[LangFields.magribend] as String,
    isha: json[LangFields.isha] as String,
    ishaend: json[LangFields.ishaend] as String,
    ishraq: json[LangFields.ishraq] as String,
    chast: json[LangFields.chast] as String,
    end: json[LangFields.end] as String,
    por: json[LangFields.por] as String,
    prt: json[LangFields.prt] as String,
    cngloc: json[LangFields.cngloc] as String,
    cnglan: json[LangFields.cnglan] as String,
    cal: json[LangFields.cal] as String,
    act: json[LangFields.act] as bool?,
  );

  Map<String, Object?> toJson() => {
    LangFields.id: id,
    LangFields.lan: lan,
    LangFields.title: title,
    LangFields.sehri: sehri,
    LangFields.sehriend: sehriend,
    LangFields.fajr: fajr,
    LangFields.fajrend: fajrend,
    LangFields.sunrise: sunrise,
    LangFields.haram: haram,
    LangFields.zuhr: zuhr,
    LangFields.zuhrend: zuhrend,
    LangFields.asr: asr,
    LangFields.asrend: asrend,
    LangFields.sunset: sunset,
    LangFields.iftarend: iftarend,
    LangFields.magrib: magrib,
    LangFields.magribend: magribend,
    LangFields.isha: isha,
    LangFields.ishaend: ishaend,
    LangFields.ishraq: ishraq,
    LangFields.chast: chast,
    LangFields.end: end,
    LangFields.por: por,
    LangFields.prt: prt,
    LangFields.cngloc: cngloc,
    LangFields.cnglan: cnglan,
    LangFields.cal: cal,
    LangFields.act: act,
  };
}
