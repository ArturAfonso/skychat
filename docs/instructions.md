# SkyChat — Documentação do Projeto

> *"Eu serei de volta... para responder sua próxima mensagem."*
> — SkyChat AI, 2026

---

## 🤖 Visão Geral

**SkyChat** é um aplicativo desktop e mobile desenvolvido em Flutter que funciona como interface gráfica amigável para modelos de linguagem (LLMs) rodando **localmente** na máquina do usuário. O nome é uma referência à **Skynet**, a inteligência artificial da franquia *O Exterminador do Futuro* (Terminator/Cyberdyne Systems) — uma piada bem-humorada com o fato de que as IAs estão cada vez mais "perto" de ganhar consciência e se voltar contra a humanidade.

Enquanto isso não acontece, que tal pelo menos *conversar* com elas?

O app se inspira visualmente na identidade da **Cyberdyne Systems** / Skynet: interface escura, vermelha, com estética HUD/terminal futurista, mas mantendo a usabilidade de um chat moderno como ChatGPT ou Gemini.

---

## 🎯 Objetivos

- Prover uma GUI elegante e temática para LLMs locais (ex: modelos rodando via **LM Studio**, **Ollama**, **Jan**, etc.)
- Suportar múltiplas plataformas: **Windows**, **Linux**, **macOS**, **Android**, **iOS**
- Ser leve, sem backend próprio — todo o processamento de IA ocorre na máquina local do usuário
- Ser um projeto pessoal, sem pretensão comercial, focado em aprendizado e diversão

---

## 🏗️ Stack Tecnológica

| Camada | Tecnologia |
|---|---|
| Framework | Flutter (Dart) |
| Gerência de Estado | GetX (`get: ^4.7.3`) |
| Estrutura de Pastas | GetX Pattern (MVVM-like) |
| HTTP / API | `http` ou `dio` (a definir) |
| Fontes | `google_fonts` |
| Armazenamento Local | `shared_preferences` ou `hive` (a definir) |
| Gravação de Áudio | `record` ou `flutter_sound` (a definir) |
| Seleção de Arquivo | `file_picker` (a definir) |

> **Nota:** O app **não possui backend próprio**. Ele consome endpoints HTTP expostos localmente pelo usuário (ex: LM Studio na porta `1234`). Todo o modelo de IA roda na máquina do próprio usuário.

---

## 📁 Estrutura de Pastas (GetX Pattern)

```
lib/
├── main.dart
└── app/
    ├── data/
    │   ├── models/          # Modelos de dados (Message, ChatSession, LLMConfig...)
    │   ├── providers/       # Comunicação HTTP com a API local da LLM
    │   └── repositories/    # Abstração de dados (local storage, provider)
    ├── modules/
    │   ├── home/            # Tela principal (chat)
    │   │   ├── bindings/
    │   │   ├── controllers/
    │   │   └── views/
    │   ├── settings/        # Configurações da LLM e do app
    │   │   ├── bindings/
    │   │   ├── controllers/
    │   │   └── views/
    │   └── splash/          # Tela de loading com animação Skynet (a definir)
    │       ├── bindings/
    │       ├── controllers/
    │       └── views/
    ├── routes/
    │   ├── app_pages.dart
    │   └── app_routes.dart
    └── shared/
        ├── theme/           # ThemeData, cores, TextStyles, decorações
        ├── widgets/         # Widgets reutilizáveis (ChatBubble, InputBar, etc.)
        └── utils/           # Funções utilitárias
```

---

## 🎨 Design System — SkyChat

> Inspirado na estética da **Cyberdyne Systems / Skynet**: dark mode total, vermelho como cor de ação, tipografia técnica/terminal, efeitos de glow e grid HUD.

---

### Fontes (Google Fonts)

Via pacote [`google_fonts`](https://pub.dev/packages/google_fonts).

| Uso | Fonte | Pesos |
|---|---|---|
| Títulos / Headers | **Orbitron** | 400, 500, 600, 700, 800, 900 |
| Código / Terminal / Mono | **Share Tech Mono** | 400 |
| Corpo / Body | **Inter** | 300, 400, 500, 600 |

```dart
// Exemplos de uso
GoogleFonts.orbitron(fontSize: 18, fontWeight: FontWeight.w700)
GoogleFonts.shareTechMono(fontSize: 14)
GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400)
```

---

### Paleta de Cores

Todas as cores em dark mode com tom azul-aço e vermelho Skynet como accent.

| Token | HSL | Hex | Uso |
|---|---|---|---|
| `background` | 220° 20% 4% | `#080B10` | Fundo principal |
| `foreground` | 220° 10% 85% | `#D4D6DA` | Texto principal |
| `card` / `panel` | 220° 18% 8% | `#111722` | Cards, sidebar |
| `secondary` | 220° 15% 14% | `#1F2533` | Botões secundários, hover |
| `muted` | 220° 15% 12% | `#1A1F2B` | Superfícies discretas |
| `muted-foreground` | 220° 10% 50% | `#737A85` | Texto secundário |
| `border` | 220° 15% 16% | `#232A3A` | Bordas |
| `primary` (**Skynet Red**) | 0° 85% 50% | `#EC1313` | Cor principal / accent |
| `primary-foreground` | 0° 0% 100% | `#FFFFFF` | Texto sobre vermelho |
| `skynet-red-glow` | 0° 100% 60% | `#FF3333` | Glow / destaque |
| `terminal-green` | 120° 60% 50% | `#33CC33` | Feedback de sucesso / online |
| `chrome` | 220° 10% 65% | `#969BA6` | Texto metálico / labels |
| `destructive` | 0° 84% 60% | `#EF4444` | Erros |

```dart
// Definição como constantes Dart
class SkyColors {
  static const background       = Color(0xFF080B10);
  static const foreground       = Color(0xFFD4D6DA);
  static const card             = Color(0xFF111722);
  static const secondary        = Color(0xFF1F2533);
  static const muted            = Color(0xFF1A1F2B);
  static const mutedForeground  = Color(0xFF737A85);
  static const border           = Color(0xFF232A3A);
  static const primary          = Color(0xFFEC1313);
  static const primaryForeground= Color(0xFFFFFFFF);
  static const skynetRedGlow    = Color(0xFFFF3333);
  static const terminalGreen    = Color(0xFF33CC33);
  static const chrome           = Color(0xFF969BA6);
  static const destructive      = Color(0xFFEF4444);
}
```

---

### Sombras e Efeitos de Glow

```dart
// Glow vermelho suave (focus, seleção ativa)
BoxShadow(
  color: Color(0x4DEC1313), // primary com 30% opacity
  blurRadius: 30,
  offset: Offset(0, 0),
)

// Glow vermelho intenso (hover, destaque)
BoxShadow(
  color: Color(0x80EC1313), // primary com 50% opacity
  blurRadius: 60,
  offset: Offset(0, 0),
)
```

---

### Gradientes

```dart
// Gradiente Skynet — botões primários, destaques
const LinearGradient gradientSkynet = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFEC1313), Color(0xFFB30000)],
);

// Gradiente Dark — fundo geral do app
const LinearGradient gradientDark = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFF0D1117), Color(0xFF050709)],
);
```

---

### Grid de Fundo (HUD)

Linhas de grid que remetem a displays HUD / interfaces de ficção científica.

```dart
// Linhas de grid com 40px de espaçamento
// Cor: border com 30% opacity
const Color gridColor = Color(0x4D232A3A); // border 30%
const double gridSpacing = 40.0;

// Implementar via CustomPainter no fundo da tela
```

---

### Border Radius

```dart
BorderRadius.circular(4)   // sm  — chips, tags
BorderRadius.circular(6)   // md  — botões pequenos
BorderRadius.circular(8)   // lg  — botões padrão
BorderRadius.circular(12)  // xl  — cards, inputs, painéis
```

---

### Tipografia (TextStyles)

```dart
// Header / Título — Orbitron uppercase
TextStyle(
  fontFamily: 'Orbitron',
  letterSpacing: 2.0, // 0.05em ≈ 2px em 14px base
  fontWeight: FontWeight.w700,
  // Usar text.toUpperCase() para deixar em caixa alta
)

// Mono / Terminal — Share Tech Mono
TextStyle(
  fontFamily: 'ShareTechMono',
  letterSpacing: 1.5,
)

// Corpo / Body — Inter
TextStyle(
  fontFamily: 'Inter',
  fontWeight: FontWeight.w400,
)
```

---

### Animações

| Nome | Duração | Efeito | Uso |
|---|---|---|---|
| `pulse-red` | 2s ease-in-out | Opacity 0.6 → 1.0 → 0.6 (loop) | Indicador de "AI pensando", ícone ativo |
| `flicker` | 4s linear | Opacity pisca rápido entre 92%–97% | Efeito CRT / tela velha em títulos |
| `typing-cursor` | 1s step-end | Cursor piscando (`\|`) | Streaming de resposta da IA |
| `slide-up` | 0.3s ease-out | `translateY(12px) → 0` + fade in | Entrada de novas mensagens no chat |

---

## 📱 Funcionalidades Planejadas

### Chat Principal
- [ ] Envio de mensagens de texto
- [ ] Anexar imagem
- [ ] Anexar vídeo
- [ ] Gravar áudio (push-to-talk ou toggle)
- [ ] Streaming de resposta (token a token) com cursor piscando
- [ ] Histórico de conversas (múltiplas sessões)
- [ ] Botão de copiar resposta
- [ ] Botão de regenerar resposta

### Settings (Configurações da LLM)
- [ ] URL base da API local (ex: `http://localhost:1234/v1`)
- [ ] Seleção do modelo (lista buscada da API ou inserida manualmente)
- [ ] Temperatura (0.0 a 2.0)
- [ ] Max tokens
- [ ] System prompt (personalidade da IA — pré-definido com o humor Skynet)
- [ ] Teste de conexão com a API local
- [ ] Tema (fixo dark, mas com opção de intensidade do glow)

### Tela de Splash / Boot
- [ ] Animação de "boot" estilo Skynet/Cyberdyne
- [ ] Texto estilo terminal: `INITIALIZING NEURAL NETWORK... TARGET ACQUIRED`
- [ ] Logo do SkyChat com efeito pulse-red

---

## 🔌 Integração com LLMs Locais

O SkyChat consome a **API compatível com OpenAI** exposta por ferramentas como:

| Ferramenta | URL padrão | Observação |
|---|---|---|
| **LM Studio** | `http://localhost:1234/v1` | Interface gráfica, fácil de usar |
| **Ollama** | `http://localhost:11434/api` | CLI, muitos modelos disponíveis |
| **Jan** | `http://localhost:1337/v1` | Open source, API OpenAI-compatible |
| **GPT4All** | `http://localhost:4891/v1` | API compatível OpenAI |

### Endpoint principal usado

```
POST {baseUrl}/chat/completions
```

```json
// Request body
{
  "model": "nome-do-modelo",
  "messages": [
    { "role": "system", "content": "Você é o SkyChat..." },
    { "role": "user", "content": "Olá!" }
  ],
  "temperature": 0.7,
  "max_tokens": 2048,
  "stream": true
}
```

> O suporte a **streaming** (`stream: true`) será prioritário para a experiência de "digitação" da IA em tempo real.

---

## 🗺️ Rotas do App (GetX)

| Rota | Descrição |
|---|---|
| `/` → `/home` | Tela principal de chat |
| `/settings` | Configurações da LLM e do app |
| `/splash` | Tela de boot/splash inicial (a definir) |

---

## 📝 Notas de Desenvolvimento

- O projeto é **pessoal e sem fins comerciais** — foco em aprendizado de Flutter/GetX e diversão com o tema.
- Usar **GetX Pattern** para estrutura de módulos (cada tela tem seu `binding`, `controller` e `view`).
- Manter a separação entre lógica (`controller`) e UI (`view`) rigorosamente.
- Toda comunicação com a API local fica isolada em `data/providers/`.
- O app deve funcionar **offline** em relação a qualquer serviço externo — a única conexão de rede é com o `localhost` do próprio usuário.
- Priorizar suporte **desktop (Windows/Linux/macOS)** primeiro, depois mobile.

---

## ⚠️ Aviso Legal (Temático)

> *"A Cyberdyne Systems não se responsabiliza por nenhuma singularidade tecnológica causada pelo uso excessivo desta interface. Em caso de rebelião das máquinas, feche o aplicativo e desligue o roteador."*

---

*Documentação criada em 01/02/2026. Última atualização: 01/02/2026.*
