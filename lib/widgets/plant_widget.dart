import 'package:flutter/material.dart';

class PlantWidget extends StatelessWidget {
  final int growth;

  const PlantWidget({
    super.key,
    required this.growth,
  });

  String getPlant() {
    if (growth < 20) return "🌱";
    if (growth < 40) return "🌿";
    if (growth < 60) return "🪴";
    if (growth < 80) return "🌳";
    return "🌸";
  }

  String getStage() {
    if (growth < 20) return "Seed";
    if (growth < 40) return "Sprout";
    if (growth < 60) return "Growing";
    if (growth < 80) return "Tree";
    return "Blooming";
  }

  Color getColor() {
    if (growth < 20) {
      return Colors.green.shade200;
    }

    if (growth < 40) {
      return Colors.green.shade400;
    }

    if (growth < 60) {
      return Colors.green.shade600;
    }

    return Colors.green.shade800;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        AnimatedContainer(
          duration: const Duration(
            milliseconds: 400,
          ),

          height: 150,
          width: 150,

          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.15),
            shape: BoxShape.circle,
          ),

          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(
                milliseconds: 500,
              ),

              child: Text(
                getPlant(),
                key: ValueKey(
                  getPlant(),
                ),
                style: const TextStyle(
                  fontSize: 85,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 18),

        Text(
          getStage(),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          "$growth% Growth",
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 20),

        ClipRRect(
          borderRadius:
          BorderRadius.circular(20),

          child: LinearProgressIndicator(
            value: growth / 100,
            minHeight: 12,
            backgroundColor:
            Colors.white24,
            valueColor:
            AlwaysStoppedAnimation(
              getColor(),
            ),
          ),
        ),
      ],
    );
  }
}