import 'package:flutter/material.dart';

class CoursesWidget extends StatelessWidget {
  const CoursesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = ['Мобильная разработка', 'ООП', 'Базы данных', 'Сетевые технологии'];
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: courses.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, i) => ListTile(
        leading: const Icon(Icons.school),
        title: Text(courses[i]),
        subtitle: const Text('Краткое описание курса'),
      ),
    );
  }
}
