  import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/settings_service.dart';
import '../main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late String _idiomaSelecionado;
  late bool _notificacoesAtivas;

  @override
  void initState() {
    super.initState();
    _idiomaSelecionado = SettingsService.language;
    _notificacoesAtivas = SettingsService.notificationsEnabled;
  }

  void _atualizarIdioma(String? novoIdioma) async {
    if (novoIdioma != null) {
      await SettingsService.setLanguage(novoIdioma);
      setState(() => _idiomaSelecionado = novoIdioma);
    }
  }

  void _atualizarNotificacoes(bool valor) async {
    await SettingsService.setNotificationsEnabled(valor);
    setState(() => _notificacoesAtivas = valor);
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Configurações (SharedPreferences)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Modo Escuro'),
            subtitle: const Text('Persistido em todo o app'),
            secondary: const Icon(Icons.dark_mode),
            value: themeProvider.isDark,
            onChanged: (valor) => themeProvider.toggleTheme(),
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Notificações'),
            subtitle: const Text('Receber alertas do sistema'),
            secondary: const Icon(Icons.notifications),
            value: _notificacoesAtivas,
            onChanged: _atualizarNotificacoes,
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Idioma'),
            trailing: DropdownButton<String>(
              value: _idiomaSelecionado,
              items: ['Português', 'Inglês', 'Espanhol'].map((String valor) {
                return DropdownMenuItem<String>(
                  value: valor,
                  child: Text(valor),
                );
              }).toList(),
              onChanged: _atualizarIdioma,
            ),
          ),
        ],
      ),
    );
  }
}