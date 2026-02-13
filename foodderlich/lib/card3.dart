import 'package:flutter/material.dart';

class Card3 extends StatelessWidget {
  const Card3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Container(
          width: 350,
          height: 450,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: const DecorationImage(
              image: AssetImage('assets/image/Carrots-with-a-kick.jpg'), 
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.book, color: Colors.white, size: 30),
              const SizedBox(height: 8),
              const Text(
                'Recipe Trends',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12.0,
                runSpacing: 8.0, 
                alignment: WrapAlignment.start, 
                children: const [
                  RecipeChip(label: 'Healthy'),
                  RecipeChip(label: 'Vegan'),
                  RecipeChip(label: 'Carrots'),
                  RecipeChip(label: 'Greens'),
                  RecipeChip(label: 'Wheat'),
                  RecipeChip(label: 'Pescetarian'),
                  RecipeChip(label: 'Mint'),
                  RecipeChip(label: 'Lemongrass'),
                  RecipeChip(label: 'Salad'),
                  RecipeChip(label: 'Water'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget สำหรับสร้าง Chip แต่ละตัว
class RecipeChip extends StatelessWidget {
  final String label;
  const RecipeChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        label,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.black.withOpacity(0.6),
      side: BorderSide.none, 
      shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}