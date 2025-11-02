# 📱 Projeto: Calculadora Flutter

Este é um projeto simples de calculadora desenvolvido com o Flutter e a linguagem Dart. O objetivo é demonstrar o conhecimento em desenvolvimento Multi-Plataforma.

## 🚀 Plataformas Suportadas

O Flutter permite que este código seja executado em diversas plataformas a partir de uma única base de código:

1.  **Mobile (Android/iOS):** Via emulador ou dispositivo físico.
2.  **Web:** Em qualquer navegador moderno (Chrome, Edge, Firefox).
3.  **Desktop (Windows/macOS/Linux):** Como um aplicativo nativo.

## 🛠️ Requisitos de Desenvolvimento

Para rodar este projeto localmente, você precisa ter instalado:

* **Flutter SDK:** Versão estável (verifique com `flutter doctor`).
* **Dart SDK:** (Vem junto com o Flutter).
* **IDE (Ambiente de Desenvolvimento Integrado):** Recomenda-se [Visual Studio Code](https://code.visualstudio.com/) ou [Android Studio](https://developer.android.com/studio).
    * *Para Windows:* É necessário ter as **"Ferramentas de Desenvolvimento para Desktop com C++"** do Visual Studio instaladas.

## ⚙️ Como Rodar o Projeto

### Passo 1: Configuração Inicial

1.  **Clone o Repositório:**
    ```bash
    git clone [SEU LINK DO REPOSITÓRIO AQUI]
    cd calculadora
    ```
2.  **Baixe as Dependências e Limpe o Cache:**
    ```bash
    flutter pub get
    flutter clean
    ```

### Passo 2: Rodar no Android Emulator

Esta é a maneira ideal para testar a experiência mobile.

1.  Abra o **Android Studio**.
2.  Vá em **Tools** > **Device Manager** e inicie o seu emulador (ex: `sdk gphone64 x86 64`).
3.  No terminal do VS Code ou na linha de comando, execute:
    ```bash
    flutter run
    ```
4.  O Flutter detectará o emulador ativo e iniciará a compilação.
    *(Se ele perguntar o alvo, escolha o número correspondente ao seu emulador).*

### Passo 3: Rodar na Web (Navegador)

Esta é a forma mais rápida de testar a interface.

1.  No terminal, certifique-se de que o Chrome ou Edge está instalado.
2.  Execute o comando, especificando a plataforma `web`:
    ```bash
    flutter run -d chrome
    ```
3.  O aplicativo será compilado e aberto automaticamente em uma nova aba do Chrome.

### Passo 4: Rodar no Desktop (Windows)

Esta opção compila o aplicativo como um programa nativo do Windows.

1.  No terminal, execute:
    ```bash
    flutter run
    ```
2.  Quando o prompt aparecer:
    ```
    Please choose one (or "q" to quit): 
    ```
    Digite **`1`** (Windows) e pressione Enter.
3.  O aplicativo será compilado e aberto em uma nova janela de desktop.

---

## 💡 Comandos Úteis

| Comando | Descrição |
| :--- | :--- |
| `flutter doctor` | Verifica se o ambiente está configurado corretamente. |
| `r` (durante a execução) | **Hot Reload:** Atualiza o código instantaneamente sem perder o estado. |
| `R` (durante a execução) | **Hot Restart:** Recarrega a aplicação do zero. |
| `flutter pub upgrade` | Atualiza todas as dependências para a versão mais recente compatível. |