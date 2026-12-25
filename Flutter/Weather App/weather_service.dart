import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class ForecastReading {

  const ForecastReading({
    required this.time,
    required this.temperature,
    required this.iconCode,
  });

  final String time;
  final double temperature;
  final String iconCode;
}

class WeatherReport {
  const WeatherReport({
    required this.temperature,
    required this.feelsLike,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.updatedAt,
    required this.forecast,
  });

  final double temperature;
  final double feelsLike;
  final String description;
  final String iconCode;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final String updatedAt;
  final List<ForecastReading> forecast;
}

class WeatherException implements Exception {
  const WeatherException(this.message);

  final String message;

  @override
  String toString() => message;
}

class WeatherService {
  static const _apiKey = String.fromEnvironment('OPENWEATHER_API_KEY');

  Future<WeatherReport> fetchMumbaiWeather() async {
    if (_apiKey.trim().isEmpty) {
      throw const WeatherException(
        'Missing API key. Restart the app with OPENWEATHER_API_KEY.',
      );
    }

    final client = http.Client();

    try {
      final responses = await Future.wait([
        _request(client, 'weather'),
        _request(client, 'forecast', extra: {'cnt': '8'}),
      ]);

      final current = responses[0];
      final forecast = responses[1];
      final main = current['main'] as Map<String, dynamic>;
      final wind = current['wind'] as Map<String, dynamic>;
      final condition = _condition(current);
      final offset = (current['timezone'] as num).toInt();

      final readings = <ForecastReading>[];

      for (final entry in forecast['list'] as List) {
        final item = entry as Map<String, dynamic>;

        readings.add(
          ForecastReading(
            time: _cityTime(item['dt'] as num, offset),
            temperature: (item['main']['temp'] as num).toDouble(),
            iconCode: _condition(item)['icon'] as String,
          ),
        );
      }

      return WeatherReport(
        temperature: (main['temp'] as num).toDouble(),
        feelsLike: (main['feels_like'] as num).toDouble(),
        description: condition['description'] as String,
        iconCode: condition['icon'] as String,
        humidity: (main['humidity'] as num).toInt(),
        windSpeed: (wind['speed'] as num).toDouble(),
        pressure: (main['pressure'] as num).toInt(),
        updatedAt: _cityTime(current['dt'] as num, offset),
        forecast: readings,
      );
    } on TimeoutException {
      throw const WeatherException('The request timed out. Please try again.');
    } on http.ClientException {
      throw const WeatherException(
        'Could not reach OpenWeather. Check your connection and try again.',
      );
    } finally {
      client.close();
    }
  }

  Future<Map<String, dynamic>> _request(
    http.Client client,
    String endpoint, {
    Map<String, String> extra = const {},
  }) async {
    final uri = Uri.https('api.openweathermap.org', '/data/2.5/$endpoint', {
      'lat': '19.0760',
      'lon': '72.8777',
      'units': 'metric',
      'appid': _apiKey,
      ...extra,
    });

    final response = await client.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode == 401 || response.statusCode == 403) {
      throw const WeatherException(
        'OpenWeather rejected the key. Check its value and API access.',
      );
    }

    if (response.statusCode == 429) {
      throw const WeatherException(
        'The request limit was reached. Wait a little before refreshing.',
      );
    }

    if (response.statusCode != 200) {
      throw WeatherException(
        'Weather is unavailable right now (HTTP ${response.statusCode}).',
      );
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Map<String, dynamic> _condition(Map<String, dynamic> item) {
    return (item['weather'] as List).first as Map<String, dynamic>;
  }

  String _cityTime(num unixSeconds, int offsetSeconds) {
    final time = DateTime.fromMillisecondsSinceEpoch(
      unixSeconds.toInt() * 1000,
      isUtc: true,
    ).add(Duration(seconds: offsetSeconds));

    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
