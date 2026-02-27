import 'dart:io';

import 'package:flutter/material.dart';
import 'package:face_app/config/constants.dart';
import 'package:face_app/models/user.dart';
import 'package:face_app/models/register_result.dart';
import 'package:face_app/services/api_service.dart';
import 'package:face_app/utils/validators.dart';
import 'package:image_picker/image_picker.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userIdController = TextEditingController();
  final _nameController = TextEditingController();
  final _apiService = ApiService();
  final _picker = ImagePicker();

  XFile? _capturedImage;
  bool _isLoading = false;

  Future<void> _pickImage() async {
    try {
      final picked = await _picker.pickImage(source: ImageSource.camera);
      if (picked != null) {
        setState(() {
          _capturedImage = picked;
        });
      }
    } catch (e) {
      _showErrorSnackBar(AppConstants.errorCapturingImage);
    }
  }

  Future<void> _registerUser() async {
    if (!_formKey.currentState!.validate()) return;
    if (_capturedImage == null) {
      _showErrorSnackBar('Por favor, tire uma foto');
      return;
    }

    setState(() => _isLoading = true);

    final user = User(
      userId: _userIdController.text.trim(),
      name: _nameController.text.trim(),
    );

    final result = await _apiService.registerUser(
      user: user,
      photoPath: _capturedImage!.path,
    );

    setState(() => _isLoading = false);

    if (mounted) {
      if (result.isError) {
        _showErrorSnackBar(result.message ?? AppConstants.errorSendingRequest);
      } else if (result.success) {
        _showSuccessDialog(result);
        _resetForm();
      } else {
        _showErrorSnackBar(result.message ?? 'Falha no cadastro');
      }
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _userIdController.clear();
    _nameController.clear();
    setState(() => _capturedImage = null);
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red.shade700,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void _showSuccessDialog(RegisterResult result) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
        title: const Text('Cadastro Realizado'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (result.userId != null) ...[
              const Text('Usuário registrado com ID:'),
              const SizedBox(height: 4),
              Text(
                result.userId!,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
            if (result.message != null) ...[
              const SizedBox(height: 8),
              Text(result.message!, textAlign: TextAlign.center),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _userIdController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _userIdController,
                decoration: const InputDecoration(
                  labelText: 'User ID',
                  hintText: 'Digite um ID único',
                ),
                validator: Validators.validateUserId,
                enabled: !_isLoading,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nome',
                  hintText: 'Digite seu nome completo',
                ),
                validator: Validators.validateName,
                enabled: !_isLoading,
              ),
              const SizedBox(height: 24),
              if (_capturedImage != null)
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue),
                  ),
                  child: Image.file(
                    File(_capturedImage!.path),
                    fit: BoxFit.cover,
                  ),
                ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : _pickImage,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Tirar Foto'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : _registerUser,
                      icon: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.check),
                      label: const Text('Cadastrar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
