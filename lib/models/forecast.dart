import 'dart:convert';
import 'package:http/http.dart' as http;

class Forecast {
  // TODO: Update with more relevant stuff

  int temperature;
  String windSpeed;
  String windDirection;
  String name;
  String shortForecast;
  String detailedForecast;
  bool isDaytime;

  Forecast({
    required this.temperature,
    required this.windSpeed,
    required this.windDirection,
    required this.name,
    required this.shortForecast,
    required this.detailedForecast,
    required this.isDaytime,
  });

  factory Forecast.fromJson(Map<String, dynamic> json) {
    return Forecast(
      temperature: json['temperature'] ?? 0,
      windSpeed: json['windSpeed'] ?? '',
      windDirection: json['windDirection'] ?? '',
      name: json['name'] ?? '',
      shortForecast: json['shortForecast'] ?? '',
      detailedForecast: json['detailedForecast'] ?? '',
      isDaytime: json['isDaytime'] ?? true,
    );
  }
}

// TODO create this function
Future<List<Forecast>> getForecastsByLocation(double lat, double long) async {
  try { // get url
    final pointUrl = "https://api.weather.gov/points/$lat,$long";
    final pointResponse = await http.get(Uri.parse(pointUrl));

    if (pointResponse.statusCode != 200) {
      throw Exception('Failed to get point info');
    }

    final pointJson = jsonDecode(pointResponse.body) as Map<String, dynamic>;
    final forecastUrl = pointJson['properties']['forecast'] as String;

    final forecastResponse = await http.get(Uri.parse(forecastUrl)); // fetch forecast details

    if (forecastResponse.statusCode != 200) {
      throw Exception('Failed to get forecast data');
    }

    final forecastJson =
        jsonDecode(forecastResponse.body) as Map<String, dynamic>;
    final periods = forecastJson['properties']['periods'] as List<dynamic>;

    final forecasts = // convert to forecast obj
        periods.map((period) => Forecast.fromJson(period)).toList();

    return forecasts;
  } catch (e) {
    print('Error fetching forecasts: $e');
    return [];
  }
}gi