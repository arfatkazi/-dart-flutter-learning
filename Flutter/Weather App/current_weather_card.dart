import 'package:material_ui/material_ui.dart';

class CurrentWeatherCard extends StatelessWidget {
  const CurrentWeatherCard({
    super.key,
    required this.temperature,
    required this.feelsLike,
    required this.description,
    required this.icon,
    required this.updatedAt,
  });

  final double temperature;
  final double feelsLike;
  final String description;
  final IconData icon;
  final String updatedAt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF264C65), Color(0xFF192A38)],
        ),
        border: Border.all(color: const Color(0xFF39566B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.location_on_outlined, size: 20, color: Colors.white70),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Mumbai, India',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                '${temperature.round()}°C',
                style: const TextStyle(
                  fontSize: 56,
                  height: 1.1,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -2,
                ),
              ),
              Icon(icon, size: 52, color: const Color(0xFFC6E8FF)),
            ],
          ),
          const SizedBox(height: 10),
          Text(description, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 20),
          Text(
            'Feels like ${feelsLike.round()}°C  ·  Updated $updatedAt IST',
            style: const TextStyle(color: Color(0xFFD2E3F0)),
          ),
        ],
      ),
    );
  }
}
