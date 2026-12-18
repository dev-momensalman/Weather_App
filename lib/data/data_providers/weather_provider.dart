import 'package:http/http.dart' as http;

class WeatherProvider {
  static const String apiKey = String.fromEnvironment('WEATHER_API_KEY');

  String _requireApiKey() {
    if (apiKey.isEmpty) {
      throw StateError(
        'Missing WEATHER_API_KEY. Run with --dart-define=WEATHER_API_KEY=your_key',
      );
    }
    return apiKey;
  }

  Future<String> getRawWeatherData(String query, {String languageCode = 'ar'}) async {
    final key = _requireApiKey();
    final String url =
        'https://api.weatherapi.com/v1/forecast.json?key=$key&q=$query&days=7&aqi=no&lang=$languageCode';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) return response.body;
    throw 'خطأ في الاتصال بالسيرفر';
  }

  Future<String> getSearchSuggestions(String query) async {
    final key = _requireApiKey();
    final String url =
        'https://api.weatherapi.com/v1/search.json?key=$key&q=$query';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) return response.body;
    throw 'فشل جلب الاقتراحات';
  }
}
