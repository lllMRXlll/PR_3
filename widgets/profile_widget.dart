import 'package:flutter/material.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          CircleAvatar(radius: 36, child: Icon(Icons.person, size: 40)),
          SizedBox(height: 12),
          Text('Щербак М.А.', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Группа: ИКБО-12-22'),
          SizedBox(height: 4),
          Text('Студенческий: 22И1866'),
        ],
      ),
    );
  }
}
