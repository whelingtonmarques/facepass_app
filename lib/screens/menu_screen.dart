
import 'package:flutter/material.dart';
import 'package:face_app/screens/register_screen.dart';
import 'package:face_app/screens/validation_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.face_retouching_natural,
                size: 80,
                color: Colors.blue.shade700,
              ),
              const SizedBox(height: 32),
              const Text(
                'Bem-vindo',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Escolha uma opção para continuar',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 48),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RegisterScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.person_add),
                label: const Text('Cadastro'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ValidationScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.verified),
                label: const Text('Validação'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
              const SizedBox(height: 48),
            //   Text(
            //     'Versão 1.0.0',
            //     textAlign: TextAlign.center,
            //     style: TextStyle(
            //       fontSize: 12,
            //       color: Colors.grey.shade400,
            //     ),
            //   ),
            ],
          ),
        ),
      ),
    );
  }
}
