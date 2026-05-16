import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import '../models/user_profile.dart';
import '../services/storage_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  String _secureTokenDisplay = "Nenhum token carregado";

  late Box<UserProfile> _profileBox;

  @override
  void initState() {
    super.initState();
    _profileBox = Hive.box<UserProfile>('user_profile_box');
  }

  void _saveProfile() {
    if (_nameController.text.isNotEmpty && _emailController.text.isNotEmpty) {
      final newProfile = UserProfile(
        name: _nameController.text,
        email: _emailController.text,
        registrationDate: DateTime.now(),
        score: 100, // Pontuação inicial padrão
      );
      _profileBox.put('current_user', newProfile);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perfil salvo com sucesso no Hive!')),
      );
    }
  }

  void _clearProfile() {
    _profileBox.delete('current_user');
    _nameController.clear();
    _emailController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Dados apagados (Direito ao Esquecimento - LGPD).')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final storage = context.read<StorageService>();

    return Scaffold(
      appBar: AppBar(title: const Text('LocalVault - Perfil')),
      body: ValueListenableBuilder(
        valueListenable: _profileBox.listenable(),
        builder: (context, Box<UserProfile> box, _) {
          final user = box.get('current_user');

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('📝 Dados do Usuário (Hive)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Nome')),
                TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'E-mail')),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: ElevatedButton(onPressed: _saveProfile, child: const Text('Salvar Perfil'))),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                        onPressed: _clearProfile,
                        child: const Text('Limpar Dados (LGPD)'),
                      ),
                    ),
                  ],
                ),
                if (user != null) ...[
                  Card(
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Dados Salvos no Box:', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Nome: ${user.name}'),
                          Text('E-mail: ${user.email}'),
                          Text('Pontuação: ${user.score} pts'),
                          Text('Cadastro: ${user.registrationDate}'),
                        ],
                      ),
                    ),
                  ),
                ],
                const Divider(height: 40),
                const Text('🔐 Token de Autenticação Segura', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text(_secureTokenDisplay, style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.grey)),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () async {
                    await storage.saveToken("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.LocalVaultTokenSecret2026");
                    setState(() => _secureTokenDisplay = "Token gerado e guardado com segurança!");
                  },
                  child: const Text('Gerar e Criptografar Token'),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () async {
                          String? token = await storage.getToken();
                          setState(() => _secureTokenDisplay = token ?? "Nenhum token encontrado.");
                        },
                        child: const Text('Recuperar Token'),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: () async {
                          await storage.deleteToken();
                          setState(() => _secureTokenDisplay = "Token deletado!");
                        },
                        child: const Text('Deletar Token', style: TextStyle(color: Colors.red)),
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}