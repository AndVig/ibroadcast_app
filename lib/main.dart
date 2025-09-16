import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const IBroadcastApp());
}

class IBroadcastApp extends StatelessWidget {
  const IBroadcastApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iBroadcast Client',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _login() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    final email = _emailController.text;
    final password = _passwordController.text;

    try {
      // 🔧 Esempio chiamata API login (da sostituire con endpoint reale)
      final response = await http.post(
        Uri.parse("https://api.ibroadcast.com/v2/login"),
        body: {
          "email": email,
          "password": password,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Qui potresti salvare il token
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => MediaScreen(data: data)),
          );
        }
      } else {
        setState(() {
          _error = "Login fallito (${response.statusCode})";
        });
      }
    } catch (e) {
      setState(() {
        _error = "Errore: $e";
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login iBroadcast")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            if (_loading)
              const CircularProgressIndicator()
            else
              ElevatedButton(
                onPressed: _login,
                child: const Text("Accedi"),
              ),
            if (_error != null) ...[
              const SizedBox(height: 16),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
          ],
        ),
      ),
    );
  }
}

class MediaScreen extends StatelessWidget {
  final dynamic data;
  const MediaScreen({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    // 🔧 In attesa di dati reali dall’API
    final fakeMedia = ["Brano 1", "Brano 2", "Brano 3"];

    return Scaffold(
      appBar: AppBar(title: const Text("La mia musica")),
      body: ListView.builder(
        itemCount: fakeMedia.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.music_note),
            title: Text(fakeMedia[index]),
          );
        },
      ),
    );
  }
}
