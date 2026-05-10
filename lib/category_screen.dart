import 'package:flutter/material.dart';

class CategoryScreen extends StatelessWidget {
  CategoryScreen({super.key});

  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.directions_run, 'label': 'Sneakers', 'color': const Color(0xFF3B82F6)},
    {'icon': Icons.star, 'label': 'Jordans', 'color': const Color(0xFFEF4444)},
    {'icon': Icons.fitness_center, 'label': 'Gym Wears', 'color': const Color(0xFF8B5CF6)},
    {'icon': Icons.business_center, 'label': 'Loafers', 'color': const Color(0xFFF59E0B)},
    {'icon': Icons.work, 'label': 'Formal Shoes', 'color': const Color(0xFF6B7280)},
    {'icon': Icons.ac_unit, 'label': 'Boots', 'color': const Color(0xFF10B981)},
    {'icon': Icons.checkroom, 'label': 'Casual Wear', 'color': const Color(0xFFEC4899)},
    {'icon': Icons.pool, 'label': 'Sandals', 'color': const Color(0xFF06B6D4)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black54, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Categories', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final cat = categories[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: (cat['color'] as Color).withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      cat['icon'] as IconData,
                      size: 35,
                      color: cat['color'] as Color,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    cat['label'] as String,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}