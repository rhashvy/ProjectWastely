import 'package:flutter/material.dart';

class PlantItem {
  final String id;
  final String name;
  final String emoji;
  final Color bgColor;

  const PlantItem({
    required this.id,
    required this.name,
    required this.emoji,
    required this.bgColor,
  });
}

const List<PlantItem> plantAvatars = [
  PlantItem(id: 'monstera', name: 'Monstera', emoji: '🌱', bgColor: Color(0xFFDCFCE7)),
  PlantItem(id: 'sunflower', name: 'Sunflower', emoji: '🌻', bgColor: Color(0xFFFEF9C3)),
  PlantItem(id: 'cactus', name: 'Cactus', emoji: '🌵', bgColor: Color(0xFFDCFCE7)),
  PlantItem(id: 'tulip', name: 'Tulip', emoji: '🌷', bgColor: Color(0xFFFCE7F3)),
  PlantItem(id: 'clover', name: 'Clover', emoji: '🍀', bgColor: Color(0xFFDCFCE7)),
  PlantItem(id: 'daisy', name: 'Daisy', emoji: '🌼', bgColor: Color(0xFFFEF3C7)),
  PlantItem(id: 'potted', name: 'Potted', emoji: '🪴', bgColor: Color(0xFFFFEDD5)),
];

class PlantAvatarWidget extends StatelessWidget {
  final String plantId;
  final double size;

  const PlantAvatarWidget({
    super.key,
    required this.plantId,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    final plant = plantAvatars.firstWhere(
      (p) => p.id == plantId,
      orElse: () => plantAvatars[5],
    );

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: plant.bgColor,
        borderRadius: BorderRadius.circular(size * 0.28),
        border: Border.all(color: const Color(0xFF22C55E).withOpacity(0.4), width: 1.5),
      ),
      alignment: Alignment.center,
      child: Text(
        plant.emoji,
        style: TextStyle(fontSize: size * 0.48),
      ),
    );
  }
}