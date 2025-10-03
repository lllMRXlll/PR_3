import 'package:flutter/material.dart';

class GalleryWidget extends StatelessWidget {
  const GalleryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(             // Column
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12.0), // Padding
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              children: List.generate(
                6,
                    (i) => Container(
                  alignment: Alignment.center,
                  child: Text('Фото ${i + 1}'),
                  decoration: BoxDecoration(
                    color: Colors.primaries[i % Colors.primaries.length].shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Возврат в галерею')),
            );
          },
          child: const Text('Обновить галерею'),
        ),
      ],
    );
  }
}
