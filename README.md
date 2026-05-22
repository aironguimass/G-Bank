# 💰 G-Bank - Carteira Digital & Conversor

Uma aplicação Flutter completa para gestão financeira, visualização de cartões de crédito e conversão de moedas em tempo real.

## 🚀 Funcionalidades

- **Gestão de Carteira:** Visualização de saldo e histórico de transações.
- **Cartões de Crédito:** Interface para gestão de cartões (MockAPI).
- **Conversor de Moedas:** Conversão dinâmica com integração de API.
- **Tema Persistente:** Suporte a Dark/Light Mode que salva a preferência do utilizador mesmo após fechar a app.
- **Navegação Fluida:** Bottom Navigation Bar para acesso rápido às principais áreas.

## 🛠️ Tecnologias Utilizadas

- **Flutter & Dart**
- **Provider:** Gestão de estado (ThemeController).
- **Shared Preferences:** Armazenamento local para persistência do tema.
- **Http:** Consumo de APIs externas.
- **MockAPI:** Simulação de dados de cartões e transações.

## 📦 Estrutura do Projeto (Essenciais)

Conforme solicitado, o projeto foi limpo e contém apenas os ficheiros necessários para a execução:

- `lib/`: Código fonte Dart (Models, Screens, Widgets, Theme).
- `android/`: Configurações nativas (incluindo permissões de Internet).
- `assets/`: Ícones e imagens de bandeiras.
- `pubspec.yaml`: Dependências do projeto.

## 🔧 Como Executar

1. **Limpeza e Dependências:**
   No terminal, execute os comandos para limpar cache e baixar as bibliotecas:
   ```bash
   flutter clean
   flutter pub get