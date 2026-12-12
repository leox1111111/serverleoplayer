# TLauncher na Ubuntu bez sudo

Wszystko trafia do katalogu domowego, więc uprawnienia admina nie są potrzebne.

| Element | Gdzie |
|---|---|
| Java 21 (jeśli systemowej nie ma) | `~/.local/share/tlauncher/jre` |
| TLauncher | `~/.local/share/tlauncher/app` |
| Komenda startowa | `~/.local/bin/tlauncher` |
| Skrót w menu | `~/.local/share/applications/tlauncher.desktop` |

## Instalacja

1. Pobierz `tlauncher.zip` do folderu `Pobrane`.
2. Pobierz `install-tlauncher.sh` z tego repo.
3. Uruchom:

```bash
bash install-tlauncher.sh ~/Pobrane/tlauncher.zip
```

## Uruchamianie

```bash
~/.local/bin/tlauncher
```

Możesz też otworzyć go z menu aplikacji (TLauncher).

## Odinstalowanie

```bash
rm -rf ~/.local/share/tlauncher ~/.local/bin/tlauncher ~/.local/share/applications/tlauncher.desktop ~/.minecraft
```

## Uwagi

- Gry i ustawienia są w `~/.minecraft`.
- Jeśli zip nie zawiera pliku `.jar`, skrypt się zatrzyma.
