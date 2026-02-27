class AppConstants {
  // API
  static const String apiBaseUrl = 'http://172.16.10.224:3000';
  static const String registerEndpoint = '/face/register';
  static const String verifyEndpoint = '/face/verify';
  static const Duration apiTimeout = Duration(seconds: 30);

  // App
  static const String appName = 'Face Recognition';
  static const String appVersion = '1.0.0';

  // Messages
  static const String errorLoadingCamera = 'Erro ao carregar câmera';
  static const String errorCapturingImage = 'Erro ao capturar imagem';
  static const String errorSendingRequest = 'Erro ao enviar solicitação';
  static const String invalidUserIdEmpty = 'ID do usuário não pode estar vazio';
  static const String invalidNameEmpty = 'Nome não pode estar vazio';
  static const String successRegistration = 'Registro realizado com sucesso!';
  static const String successVerification = 'Verificação realizada com sucesso!';
  static const String pleaseWait = 'Por favor, aguarde...';
  static const String noImageCaptured = 'Nenhuma imagem foi capturada';

  // Validation
  static const int minUserIdLength = 3;
  static const int maxUserIdLength = 11;
  static const int minNameLength = 3;
  static const int maxNameLength = 100;
}
