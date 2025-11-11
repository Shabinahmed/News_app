import 'package:flutter/material.dart';

class CategoryScreen extends StatelessWidget {
  final String selected;
  const CategoryScreen({super.key, required this.selected});

  static const List<Map<String, dynamic>> categories = [
    {'name': 'general', 'icon': Icons.public, 'color': Colors.blue},
    {'name': 'business', 'icon': Icons.business_center, 'color': Colors.green},
    {'name': 'entertainment', 'icon': Icons.movie_creation, 'color': Colors.purple},
    {'name': 'health', 'icon': Icons.health_and_safety, 'color': Colors.red},
    {'name': 'science', 'icon': Icons.science, 'color': Colors.teal},
    {'name': 'sports', 'icon': Icons.sports_soccer, 'color': Colors.orange},
    {'name': 'technology', 'icon': Icons.computer, 'color': Colors.indigo},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'Select Category',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 per row
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            final bool isSelected = category['name'] == selected;

            return GestureDetector(
              onTap: () => Navigator.pop(context, category['name']),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: isSelected
                      ? category['color'].withOpacity(0.85)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: const Offset(2, 3),
                    ),
                  ],
                  border: Border.all(
                    color: isSelected
                        ? category['color'].withOpacity(0.9)
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundColor: isSelected
                          ? Colors.white
                          : category['color'].withOpacity(0.2),
                      radius: 28,
                      child: Icon(
                        category['icon'],
                        size: 28,
                        color: isSelected
                            ? category['color']
                            : category['color'].withOpacity(0.9),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      category['name'].toString().toUpperCase(),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: isSelected ? Colors.white : Colors.grey.shade800,
                      ),
                    ),
                    if (isSelected) ...[
                      const SizedBox(height: 6),
                      const Icon(Icons.check_circle,
                          color: Colors.white, size: 20),
                    ]
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
