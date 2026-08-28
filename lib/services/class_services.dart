import 'http_client.dart';

class Time {
  int? id;
  String? loc; // location name for UI
  String url; // location url for api endpoint
  String? flg; // an asset flag icon for that location
  bool act;
  String? dateTime; // the dateTime in that location

  Time({this.id, this.loc, required this.url, this.flg, required this.act});

  Future<void> getTime() async {
    try {
      final response = await HttpClient.create(ignoreCache: true)
          .get('https://time.now/developer/api/timezone/$url');

      // get properties from json
      String datetime = response.data['datetime'];
      datetime = datetime.substring(0, datetime.length - 6);
      dateTime = datetime;
    } catch (e) {
      dateTime = 'could not get time $e';
    }
  }
}

class Lang {
  int? id;
  String? lan; // language code for UI
  String? title; // language name for UI
  String? pic; // an asset picture for that language
  bool act;

  Lang({this.id, this.lan, this.title, this.pic, required this.act});
}
