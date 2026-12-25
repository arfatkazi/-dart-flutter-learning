import 'package:material_ui/material_ui.dart';

class HourCard extends StatelessWidget {
  const HourCard(this.time, this.icon, this.temperature, {super.key});

  final String time;
  final IconData icon;
  final String temperature;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 94),
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF2B2931),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            time,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Icon(icon, size: 32, color: Colors.white),
          const SizedBox(height: 8),
          Text(temperature),
        ],
      ),
    );
  }
}
