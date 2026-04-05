# Design System — AI Dashboard → Flutter Task Manager

Design system completo extraído do app de AI Dashboard (dark/light, accent neon lime).

---

## 🎨 Paleta de Cores

| Token                    | Hex         | Uso                                      |
|--------------------------|-------------|------------------------------------------|
| `lime`                   | `#CCFF00`   | Accent principal, botões, ativo, badges  |
| `bgPrimaryDark`          | `#0A0A0A`   | Fundo geral dark                         |
| `bgSecondaryDark`        | `#161616`   | Cards dark                               |
| `bgTertiaryDark`         | `#1E1E1E`   | Cards secundários, inputs dark           |
| `bgQuaternaryDark`       | `#252525`   | Elementos profundos dark                 |
| `bgPrimaryLight`         | `#FFFFFF`   | Fundo geral light                        |
| `bgSecondaryLight`       | `#F0F0EE`   | Cards light                              |
| `textPrimaryDark`        | `#FFFFFF`   | Texto principal dark                     |
| `textSecondaryDark`      | `#9A9A9A`   | Texto secundário dark                    |
| `textPrimaryLight`       | `#0A0A0A`   | Texto principal light                    |
| `positive`               | `#CCFF00`   | Badges e deltas positivos                |
| `negative`               | `#FF5533`   | Badges e deltas negativos                |

---

## ✏️ Tipografia

| Estilo          | Tamanho | Peso  | Uso                          |
|-----------------|---------|-------|------------------------------|
| `displayXL`     | 40px    | 700   | Métricas grandes (86h, +360%)|
| `displayLarge`  | 32px    | 700   | Métricas médias ($196k)      |
| `headingXL`     | 26px    | 700   | Títulos de seção             |
| `headingMedium` | 18px    | 600   | Sub-seções                   |
| `bodyLarge`     | 15px    | 400   | Descrições, listas           |
| `bodyMedium`    | 13px    | 400   | Textos secundários           |
| `labelMedium`   | 12px    | 600   | Chips, badges, tags          |
| `labelSmall`    | 10px    | 600   | Mini labels, tooltips        |

**Fonte recomendada:** `DM Sans` (Google Fonts)

---

## 📐 Espaçamentos e Bordas

```
xs  = 4px    sm  = 8px    md  = 12px   lg  = 16px
xl  = 20px   xxl = 24px   xxxl = 32px
screenPadding = 20px
```

| Border Radius | Valor  | Uso                          |
|---------------|--------|------------------------------|
| `xs`          | 6px    | Badges, tooltips             |
| `sm`          | 10px   | Chips, tags                  |
| `md`          | 16px   | Cards menores                |
| `lg`          | 20px   | Cards principais             |
| `xl`          | 24px   | Cards grandes, modais        |
| `full`        | 999px  | Pills, botões, inputs        |

---

## 🧩 Componentes

| Widget           | Arquivo            | Descrição                                  |
|------------------|--------------------|--------------------------------------------|
| `MetricCard`     | `app_widgets.dart` | Card com valor grande + label + ícone      |
| `StatBadge`      | `app_widgets.dart` | Badge colorido "+3.0%" / "-2.6%"           |
| `PromptChip`     | `app_widgets.dart` | Chip de sugestão/filtro com estado ativo   |
| `RoundIconButton`| `app_widgets.dart` | Botão circular com badge opcional          |
| `DataRowItem`    | `app_widgets.dart` | Item de lista com título, valor e badge    |
| `ChatInputBar`   | `app_widgets.dart` | Input de chat com mic e send               |
| `SectionHeader`  | `app_widgets.dart` | Header de seção com badge de contagem      |
| `SimpleBarChart` | `app_widgets.dart` | Gráfico de barras com barra ativa em lime  |
| `ConnectorButton`| `app_widgets.dart` | Botão circular para conectores/integrações |
| `LimeButton`     | `app_widgets.dart` | Botão pill principal accent lime           |

---

## 🚀 Como usar

### 1. Adicionar fonte DM Sans
```yaml
# pubspec.yaml
dependencies:
  google_fonts: ^6.2.1
```

### 2. Aplicar tema no MaterialApp
```dart
MaterialApp(
  theme:     AppTheme.light,
  darkTheme: AppTheme.dark,
  themeMode: ThemeMode.system, // segue o SO
)
```

### 3. Usar widgets
```dart
// Card de métrica
MetricCard(
  value: '86h',
  label: 'Tempo gasto em tarefas ad hoc',
  icon: Icon(Icons.timer_outlined),
)

// Botão principal
LimeButton(
  label: 'Nova Tarefa',
  icon: Icons.add_rounded,
  onTap: () {},
)

// Badge de status
StatBadge(label: '+3.0%', positive: true)

// Input de chat/busca
ChatInputBar(
  hintText: 'Buscar tarefas...',
  onSend: () {},
)
```

---

## 📁 Estrutura de arquivos

```
lib/
  theme/
    app_colors.dart       ← Todas as cores
    app_typography.dart   ← Estilos de texto
    app_tokens.dart       ← Espaçamentos, radii, sombras
    app_theme.dart        ← ThemeData dark e light
  widgets/
    app_widgets.dart      ← Componentes reutilizáveis
  screens/
    task_home_screen.dart ← Exemplo de tela
main.dart                 ← Entry point
```
