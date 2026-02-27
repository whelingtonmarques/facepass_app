import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:face_app/config/constants.dart';
import 'package:face_app/models/verify_result.dart';
import 'package:face_app/services/api_service.dart';
import 'package:face_app/utils/validators.dart';

class ValidationScreen extends StatefulWidget {
  const ValidationScreen({super.key});

  @override
  State<ValidationScreen> createState() => _ValidationScreenState();
}

class _ValidationScreenState extends State<ValidationScreen> {
  final _userIdController = TextEditingController();
  final _apiService = ApiService();

  CameraController? _cameraController;
  Future<void>? _initializeCameraFuture;
  String? _cameraError;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _initializeCameraFuture = _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() => _cameraError = 'Nenhuma câmera encontrada no dispositivo.');
        return;
      }

      final selectedCamera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      final controller = CameraController(selectedCamera, ResolutionPreset.medium, enableAudio: false);

      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }

      setState(() {
        _cameraController = controller;
        _cameraError = null;
      });
    } catch (e) {
      if (mounted) {
        setState(() => _cameraError = 'Falha ao inicializar câmera: $e');
      }
    }
  }

  Future<XFile?> _captureImage() async {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized) return null;
    try {
      return await controller.takePicture();
    } catch (_) {
      return null;
    }
  }

  Future<void> _verifyUser() async {
    if (_isProcessing) return;

    setState(() => _isProcessing = true);

    final capturedImage = await _captureImage();

    if (capturedImage == null) {
      setState(() => _isProcessing = false);
      if (mounted) {
        _showErrorSnackBar(AppConstants.noImageCaptured);
      }
      return;
    }

    // Validação do userId se necessário
    if (_userIdController.text.isNotEmpty) {
      final validationError = Validators.validateOptionalUserId(_userIdController.text);
      if (validationError != null) {
        setState(() => _isProcessing = false);
        if (mounted) {
          _showErrorSnackBar(validationError);
        }
        return;
      }
    }

    final result = await _apiService.verifyUser(
      photoPath: capturedImage.path,
      userId: _userIdController.text.isNotEmpty ? _userIdController.text.trim() : null,
    );

    setState(() => _isProcessing = false);

    if (mounted) {
      if (result.isError) {
        _showErrorSnackBar(result.message ?? AppConstants.errorSendingRequest);
      } else if (result.access) {
        _showSuccessDialog(result);
      } else {
        _showDeniedDialog(result);
      }
    }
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

  void _showSuccessDialog(VerifyResult result) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
        title: const Text('Acesso Autorizado'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (result.userName != null)
              Text(result.userName!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (result.mode != null) Chip(label: Text('Modo: ${result.mode}'), backgroundColor: Colors.green.shade50),
            if (result.message != null) ...[
              const SizedBox(height: 8),
              Text(result.message!, textAlign: TextAlign.center),
            ],
          ],
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }

  void _showDeniedDialog(VerifyResult result) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        icon: const Icon(Icons.cancel, color: Colors.red, size: 48),
        title: const Text('Acesso Negado'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (result.mode != null) Chip(label: Text('Modo: ${result.mode}'), backgroundColor: Colors.red.shade50),
            if (result.message != null) ...[
              const SizedBox(height: 8),
              Text(result.message!, textAlign: TextAlign.center),
            ],
          ],
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }

  @override
  void dispose() {
    final controller = _cameraController;
    _cameraController = null;
    controller?.dispose();
    _userIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Validação')),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextFormField(
                  controller: _userIdController,
                  decoration: const InputDecoration(
                    labelText: 'User ID (opcional)',
                    hintText: 'Deixe vazio para validação sem ID',
                  ),
                  enabled: !_isProcessing,
                ),
                Flexible(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue, width: 3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: FutureBuilder<void>(
                      future: _initializeCameraFuture,
                      builder: (context, snapshot) {
                        if (_cameraError != null) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.error_outline, size: 30),
                                  const SizedBox(height: 8),
                                  Text(_cameraError!, textAlign: TextAlign.center),
                                  const SizedBox(height: 8),
                                  TextButton(
                                    onPressed: () {
                                      setState(() {
                                        _cameraError = null;
                                        _initializeCameraFuture = _initCamera();
                                      });
                                    },
                                    child: const Text('Tentar novamente'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        if (snapshot.connectionState != ConnectionState.done ||
                            _cameraController == null ||
                            !_cameraController!.value.isInitialized) {
                          return const Center(child: CircularProgressIndicator());
                        }

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CameraPreview(_cameraController!),
                        );
                      },
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _isProcessing
                      ? null
                      : () async {
                          await _verifyUser();
                        },
                  label: const Text('Validar'),
                ),
              ],
            ),
          ),
          if (_isProcessing)
            Container(
              color: Colors.black45,
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Processando...', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
