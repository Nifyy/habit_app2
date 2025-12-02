import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class HabitCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final String? goal;
  final bool hasControls;
  final Color accentColor;

  const HabitCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.goal,
    this.hasControls = false,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(25),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: 22),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (goal != null) ...[
            const SizedBox(height: 6),
            Text(
              "Goal $goal",
              style: const TextStyle(
                color: Colors.white38,
                fontSize: 12,
              ),
            ),
          ],
          const Spacer(),
          if (hasControls)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Iconsax.minus,
                    color: Colors.white38,
                    size: 22,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Iconsax.add_circle,
                    color: accentColor,
                    size: 22,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
