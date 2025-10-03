import 'package:flutter/material.dart';

class SettingsWidget extends StatefulWidget {
  const SettingsWidget({super.key});

  @override
  State<SettingsWidget> createState() => _SettingsWidgetState();
}

class _SettingsWidgetState extends State<SettingsWidget> {
  bool _darkMode = false;
  @override
  void initState() {
    super.initState();
    // Тут можно инициализировать состояние (из SharedPreferences и т.п.)
    _darkMode = false;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Темная тема (демо)'),
            value: _darkMode,
            onChanged: (v) => setState(() => _darkMode = v),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              // Демонстрация реакции: всплывающее сообщение
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Настройки сохранены (демо)')),
              );
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
  }
}
