# Face Recognition App - Refatoração

## 📁 Estrutura do Projeto

```
lib/
├── main.dart                    # Ponto de entrada da aplicação
├── config/                      # Configurações globais
│   ├── constants.dart          # Constantes da aplicação
│   └── theme.dart              # Temas e estilos globais
├── models/                      # Modelos de dados
│   ├── user.dart               # Modelo de usuário
│   └── verification_result.dart # Resultado de verificação
├── services/                    # Serviços de lógica de negócio
│   ├── api_service.dart        # Serviço de API REST
│   └── camera_service.dart     # Serviço de câmera (opcional)
├── screens/                     # Telas da aplicação
│   ├── menu_screen.dart        # Tela inicial/menu
│   ├── register_screen.dart    # Tela de cadastro
│   └── validation_screen.dart  # Tela de validação
├── widgets/                     # Componentes reutilizáveis
│   └── camera_preview_box.dart # Widget de preview da câmera
└── utils/                       # Utilitários
    └── validators.dart         # Validadores de formulário
```

## 🎯 Principais Melhorias

### 1. **Separação de Responsabilidades**
   - **Services**: Lógica de negócio isolada (API, câmera)
   - **Models**: Estrutura de dados bem definida
   - **Widgets**: Componentes reutilizáveis
   - **Screens**: Apenas UI e navegação

### 2. **Configuração Centralizada**
   - `constants.dart`: URLs, strings, timeouts
   - `theme.dart`: Temas, cores, estilos consistentes

### 3. **Validação de Entrada**
   - Validadores centralizados em `validators.dart`
   - Validação em formulários com `TextFormField`
   - Mensagens de erro claras

### 4. **Tratamento de Erros**
   - Diálogos de erro e sucesso
   - Try-catch em operações assíncronas
   - Feedback visual com `CircularProgressIndicator`

### 5. **Modelos de Dados**
   - `User`: Encapsula dados do usuário
   - `VerificationResult`: Resultado tipado da verificação

### 6. **Interface Melhorada**
   - Material Design 3
   - Ícones nos botões
   - Espaçamento consistente
   - AppBar aprimorada

## 🚀 Como Usar

### Cadastro
1. Clique em "Cadastro" no menu
2. Preencha User ID e Nome
3. Tire uma foto com a câmera
4. Clique em "Cadastrar"

### Validação
1. Clique em "Validação" no menu
2. (Opcional) Preencha User ID para validação 1:1
3. Deixe vazio para validação 1:N
4. Clique em "Validar (1:1)" ou "Validar (1:N)"

## 📝 Constantes

Altere `lib/config/constants.dart` para:
- Mudar URL da API: `apiBaseUrl`
- Ajustar timeouts: `apiTimeout`
- Modificar mensagens

## 🎨 Temas

Customize a aparência em `lib/config/theme.dart`:
- Cores
- Estilos de botões
- Estilos de input

## 🔧 Adições Sugeridas

- [ ] State management (GetX, Provider, Riverpod)
- [ ] Persistência local (Hive, SQLite)
- [ ] Logging estruturado
- [ ] Testes unitários
- [ ] Animações
- [ ] Múltiplos idiomas (i18n)

## 📦 Dependências

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  http: ^1.6.0
  image_picker: ^1.2.1
  camera: ^0.12.0
```

---

Aplicação refatorada com arquitetura profissional! 🎉
