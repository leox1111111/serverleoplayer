# Minecraft Launcher na Ubuntu bez uprawnień administratora

Instalacja nie wymaga `sudo`. Wszystko trafia do katalogu domowego:

| Co | Gdzie |
|---|---|
| Java 21 (przenośna) | `~/.local/share/mc-launcher/java` |
| Launcher | `~/.local/share/mc-launcher/launcher.jar` |
| Polecenie startowe | `~/.local/bin/mc-launcher` |
| Skrót w menu | `~/.local/share/applications/mc-launcher.desktop` |

## Zawartość repozytorium

- `install.sh` – skrypt instalacyjny
- `*.jar` – plik launchera (dokładnie jeden plik `.jar`)
- `README.md` – ta instrukcja

## Instalacja

1. Na GitHubie: **Code → Download ZIP**.
2. Rozpakuj ZIP (np. w `~/Pobrane`).
3. Otwórz terminal w rozpakowanym katalogu i uruchom:

```bash
bash install.sh
```

Skrypt pobiera ok. 50 MB (Java). Wymaga internetu tylko przy pierwszej instalacji.

## Uruchamianie

```bash
~/.local/bin/mc-launcher
```

albo z menu aplikacji: **Minecraft Launcher**.

## Aktualizacja launchera

Podmień plik `.jar` w repozytorium, pobierz ZIP ponownie i uruchom `bash install.sh`. Java nie jest pobierana drugi raz.

## Odinstalowanie

```bash
rm -rf ~/.local/share/mc-launcher ~/.local/bin/mc-launcher ~/.local/share/applications/mc-launcher.desktop
```

Gry i światy zapisane przez launcher (zwykle `~/.minecraft`) zostają – usuń ręcznie, jeśli trzeba.

## Problemy

- **„brak pliku .jar”** – plik `.jar` musi leżeć w tym samym katalogu co `install.sh`.
- **Skrót nie pojawia się w menu** – wyloguj się i zaloguj ponownie.
- **Plik `.jar` większy niż 25 MB** – przez przeglądarkę GitHub go nie przyjmie; wtedy dodaj go jako *Release* (Releases → Draft a new release → załącz plik).
