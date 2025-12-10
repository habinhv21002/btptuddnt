import 'dart:convert';
import 'package:http/http.dart' as http;

const String apiKey = '8SyvgbYX6Rry1pWNlKcepi9dseUbdaSN';
const String openWeatherMapURL = 'https://api.openweathermap.org/data/2.5/weather';

class NetworkHelper {
  NetworkHelper(this.url);

  final String url;

  Future getData() async {
    http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      String data = response.body;
      return jsonDecode(data);
    } else {
      print('Error: ${response.statusCode}');
    }
  }
}
