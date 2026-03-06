import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:practice/core/network/statess.dart';
import 'package:practice/data/model/model.dart';

abstract class HomeApi {
  //https://newsapi.org/v2/everything?q=bitcoin&apiKey=16db703ebe8c44f19665ea4d408b064b

  static Future<Result<News>> everything() async {
    try {
      Uri url = Uri.https("newsapi.org", "/v2/everything", {
        "q": "bitcoin",
        "apiKey": "16db703ebe8c44f19665ea4d408b064b",
      });
      var response = await http.get(url);
      var responseString = response.body;
      var json = jsonDecode(responseString);
      var newsApi = News.fromJson(json);
      return Success<News>(data: newsApi);
    } catch (e) {
      return Error<News>(e.toString());
    }
  }
}
