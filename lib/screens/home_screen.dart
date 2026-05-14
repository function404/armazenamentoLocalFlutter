import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _tokenController = TextEditingController();
  String _tokenExibido = "Nenhum token salvo";

  Future<void> _salvarToken() async {
    if (_tokenController.text.isNotEmpty) {
      await StorageService.saveToken(_tokenController.text);
      _tokenController.clear();
      _mostrarAlerta("Token guardado no cofre seguro!", Colors.green);
    }
  }

  Future<void> _recuperarToken() async {
    final token = await StorageService.getToken();
    setState(() {
      _tokenExibido = token ?? "Token não encontrado";
    });
  }

  Future<void> _deletarToken() async {
    await StorageService.deleteToken();
    setState(() {
      _tokenExibido = "Token removido com sucesso";
    });
  }

  void _mostrarAlerta(String msg, Color cor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: cor, behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LocalVault', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.account_circle, size: 40, color: Colors.indigo),
                title: const Text('Meu Perfil (Hive)'),
                subtitle: const Text('Gerir dados NoSQL locais'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => Navigator.pushNamed(context, '/profile'),
              ),
            ),
            const SizedBox(height: 32),
            
            const Text("Cofre de Segurança (Secure Storage)", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            TextField(
              controller: _tokenController,
              decoration: const InputDecoration(
                labelText: 'Token de Autenticação',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.vpn_key),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _salvarToken, child: const Text('Guardar')),
                ElevatedButton(onPressed: _recuperarToken, child: const Text('Recuperar')),
                IconButton(
                  onPressed: _deletarToken, 
                  icon: const Icon(Icons.delete_forever, color: Colors.red)
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.indigo.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: SelectableText(
                "Valor Recuperado: $_tokenExibido",
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}