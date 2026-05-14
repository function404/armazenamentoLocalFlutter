import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nomeCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _pontosCtrl = TextEditingController();
  UserProfile? _perfilAtual;

  @override
  void initState() {
    super.initState();
    _carregarPerfil();
  }

  void _carregarPerfil() {
    setState(() {
      _perfilAtual = StorageService.userBox.get('currentUser');
      if (_perfilAtual != null) {
        _nomeCtrl.text = _perfilAtual!.nome;
        _emailCtrl.text = _perfilAtual!.email;
        _pontosCtrl.text = _perfilAtual!.pontuacao.toString();
      }
    });
  }

  Future<void> _salvarPerfil() async {
    final novoPerfil = UserProfile(
      nome: _nomeCtrl.text.isEmpty ? 'Sem Nome' : _nomeCtrl.text,
      email: _emailCtrl.text.isEmpty ? 'sem@email.com' : _emailCtrl.text,
      pontuacao: int.tryParse(_pontosCtrl.text) ?? 0,
      dataCadastro: _perfilAtual?.dataCadastro ?? DateTime.now(),
    );

    await StorageService.userBox.put('currentUser', novoPerfil);
    
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Perfil guardado com sucesso!'), backgroundColor: Colors.green),
    );
    _carregarPerfil();
  }

  Future<void> _apagarPerfil() async {
    await StorageService.userBox.delete('currentUser');
    _nomeCtrl.clear();
    _emailCtrl.clear();
    _pontosCtrl.clear();
    
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Todos os dados foram excluídos permanentemente.'), backgroundColor: Colors.red),
    );
    _carregarPerfil();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meu Perfil (Hive)')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_perfilAtual != null) ...[
              const Icon(Icons.check_circle, color: Colors.green, size: 50),
              const SizedBox(height: 8),
              const Text('Perfil Local Encontrado', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Membro desde: ${_perfilAtual!.dataCadastro.day}/${_perfilAtual!.dataCadastro.month}/${_perfilAtual!.dataCadastro.year}', textAlign: TextAlign.center),
              const SizedBox(height: 24),
            ],

            TextField(
              controller: _nomeCtrl,
              decoration: const InputDecoration(labelText: 'Nome Completo', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailCtrl,
              decoration: const InputDecoration(labelText: 'E-mail', border: OutlineInputBorder()),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _pontosCtrl,
              decoration: const InputDecoration(labelText: 'Pontuação Inicial', border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _salvarPerfil,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
              child: const Text('Salvar Perfil (Hive)', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 16),
            
            OutlinedButton.icon(
              onPressed: _perfilAtual == null ? null : _apagarPerfil,
              icon: const Icon(Icons.delete_forever, color: Colors.red),
              label: const Text('Esquecer Meus Dados (LGPD)', style: TextStyle(color: Colors.red)),
              style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.red), padding: const EdgeInsets.symmetric(vertical: 16)),
            ),
          ],
        ),
      ),
    );
  }
}