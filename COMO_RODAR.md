# Como Rodar o Projeto

## Pré-requisitos

- **Flutter SDK** instalado (verificar com `flutter doctor`)
- **Chrome** instalado (para rodar na web)
- **Visual Studio Build Tools** (para rodar no Windows desktop)
- Android Studio (opcional, para rodar no Android)

## Instalar dependências

Rode **apenas uma vez**, ou quando adicionar/alterar pacotes no `pubspec.yaml`:

```bash
flutter pub get
```

## Rodar a aplicação

### No Chrome (Web)

```bash
flutter run -d chrome
```

### No Windows (Desktop)

```bash
flutter run -d windows
```

### No Android (precisa de emulador ou dispositivo conectado)

```bash
flutter run -d android
```

### Listar dispositivos disponíveis

```bash
flutter devices
```

## Comandos úteis

| Comando                  | Descrição                                      |
| ------------------------ | ---------------------------------------------- |
| `flutter doctor`         | Verifica se o ambiente está configurado         |
| `flutter pub get`        | Instala as dependências do projeto              |
| `flutter run -d chrome`  | Roda o app no Chrome                            |
| `flutter run -d windows` | Roda o app como aplicação Windows               |
| `flutter devices`        | Lista os dispositivos/plataformas disponíveis   |
| `flutter clean`          | Limpa o cache de build (útil quando dá erro)    |
| `r` (no terminal)        | Hot Reload (aplica mudanças sem reiniciar)      |
| `R` (no terminal)        | Hot Restart (reinicia o app mantendo o estado)  |
| `q` (no terminal)        | Encerra a aplicação                             |

## Resumo

- `flutter pub get` → **só quando mexer nas dependências**
- `flutter run -d chrome` → **toda vez que quiser rodar o app**
