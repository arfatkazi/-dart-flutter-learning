import 'package:material_ui/material_ui.dart';

import 'current_weather_card.dart';
import 'detail_card.dart';
import 'hour_card.dart';
import 'weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _service = WeatherService();

  WeatherReport? _report;
  String? _error;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    if (_loading) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final report = await _service.fetchMumbaiWeather();
      if (!mounted) return;

      setState(() {
        _report = report;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _error = error is WeatherException
            ? error.message
            : 'The weather response could not be read. Please try again.';
        _loading = false;
      });
    }
  }

  IconData _weatherIcon(String code) {
    if (code == '01n') return Icons.nights_stay_outlined;

    if (code.startsWith('01')) return Icons.wb_sunny_outlined;
    if (code.startsWith('02')) return Icons.wb_cloudy_outlined;
    if (code.startsWith('09') || code.startsWith('10')) {
      return Icons.water_drop_outlined;
    }
    if (code.startsWith('11')) return Icons.thunderstorm_outlined;
    if (code.startsWith('13')) return Icons.ac_unit;
    if (code.startsWith('50')) return Icons.blur_on;

    return Icons.cloud_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101820),
        title: const Text('Weather'),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: 'Refresh weather',
            onPressed: _loading ? null : _loadWeather,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    final report = _report;

    if (report == null) {
      if (_loading) {
        return const Center(
          child: CircularProgressIndicator(
            semanticsLabel: 'Loading Mumbai weather',
          ),
        );
      }

      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: _errorPanel(),
        ),
      );
    }

    const headingStyle = TextStyle(
      fontSize: 21,
      fontWeight: FontWeight.w600,
    );

    return RefreshIndicator(
      onRefresh: _loadWeather,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_loading) ...[
                    const LinearProgressIndicator(
                      semanticsLabel: 'Updating weather',
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (_error != null) ...[
                    _errorPanel(),
                    const SizedBox(height: 12),
                  ],
                  CurrentWeatherCard(
                    temperature: report.temperature,
                    feelsLike: report.feelsLike,
                    description: report.description,
                    icon: _weatherIcon(report.iconCode),
                    updatedAt: report.updatedAt,
                  ),
                  const SizedBox(height: 26),
                  const Text('3-hour forecast', style: headingStyle),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final reading in report.forecast)
                          HourCard(
                            reading.time,
                            _weatherIcon(reading.iconCode),
                            '${reading.temperature.round()}°C',
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  const Text('Weather details', style: headingStyle),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C2833),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: DetailCard(
                            Icons.water_drop_outlined,
                            'Humidity',
                            '${report.humidity}%',
                          ),
                        ),
                        Expanded(
                          child: DetailCard(
                            Icons.air,
                            'Wind',
                            '${report.windSpeed.toStringAsFixed(1)} m/s',
                          ),
                        ),
                        Expanded(
                          child: DetailCard(
                            Icons.speed,
                            'Pressure',
                            '${report.pressure} hPa',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Weather data from OpenWeather',
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _errorPanel() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.cloud_off_outlined, size: 32),
        const SizedBox(height: 12),
        Text(
          _error ?? 'Weather is unavailable.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _loadWeather,
          icon: const Icon(Icons.refresh),
          label: const Text('Try again'),
        ),
      ],
    );
  }
}
