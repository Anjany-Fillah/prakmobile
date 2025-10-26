// lib/pages/register_page.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameC = TextEditingController();
  final _emailC = TextEditingController();
  final _passwordC = TextEditingController();
  final AuthService _auth = AuthService();
  bool _loading = false;
  String? _message;

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _message = null; });

    final resp = await _auth.register(_usernameC.text, _emailC.text, _passwordC.text);
    setState(() { _loading = false; });

    if (resp.statusCode == 201) {
      // sukses (modul menyebut 201 Created untuk register sukses)
      setState(() { _message = 'Registrasi berhasil — Silakan login.'; });
    } else {
      // tampilkan pesan error dari server bila ada
      try {
        final body = jsonDecode(resp.body);
        setState(() {
          _message = body['message'] ?? 'Registrasi gagal (server response).';
        });
      } catch (e) {
        setState(() { _message = 'Registrasi gagal: ${resp.statusCode}'; });
      }
    }
  }

  @override
  void dispose() {
    _usernameC.dispose(); _emailC.dispose(); _passwordC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (_message != null) ...[
              Text(_message!, style: TextStyle(color: Colors.red)),
              SizedBox(height: 8),
            ],
            Form(
              key: _formKey,
              child: Column(children: [
                TextFormField(
                  controller: _usernameC,
                  decoration: InputDecoration(labelText: 'Username'),
                  validator: (v) => (v==null || v.trim().length < 3) ? 'Masukkan username (min 3)' : null,
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: _emailC,
                  decoration: InputDecoration(labelText: 'Email'),
                  validator: (v) => (v==null || !v.contains('@')) ? 'Masukkan email valid' : null,
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: _passwordC,
                  decoration: InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: (v) => (v==null || v.length < 6) ? 'Password minimal 6 karakter' : null,
                ),
                SizedBox(height: 16),
                _loading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _register,
                      child: const Text('Register'),
                    ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
