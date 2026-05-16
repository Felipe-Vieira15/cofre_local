import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          SwitchListTile(
            title: const Text('Modo Escuro'),
            subtitle: const Text('Altera o tema visual do aplicativo'),
            value: settings.isDarkMode,
            onChanged: (val) => settings.toggleTheme(val),
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Notificações Push'),
            subtitle: const Text('Ativa ou desativa alertas do sistema'),
            value: settings.notificationsEnabled,
            onChanged: (val) => settings.toggleNotifications(val),
          ),
          const Divider(),
          ListTile(
            title: const Text('Idioma do App'),
            subtitle: Text(settings.languageCode == 'pt' ? 'Português' : 'English'),
            trailing: DropdownButton<String>(
              value: settings.languageCode,
              items: const [
                DropdownMenuItem(value: 'pt', child: Text('Português')),
                DropdownMenuItem(value: 'en', child: Text('English')),
              ],
              onChanged: (value) {
                if (value != null) settings.setLanguage(value);
              },
            ),
          ),
        ],
      ),
    );
  }
}