#!/usr/bin/env bash
# Instalacja launchera .jar bez uprawnien administratora (Ubuntu).
# Wszystko trafia do katalogu domowego uzytkownika.
set -euo pipefail

APP_DIR="$HOME/.local/share/mc-launcher"
BIN_DIR="$HOME/.local/bin"
DESK_DIR="$HOME/.local/share/applications"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Znajdz plik .jar obok skryptu
JAR="$(find "$SRC_DIR" -maxdepth 1 -name '*.jar' | head -n1)"
if [ -z "$JAR" ]; then
  echo "BLAD: brak pliku .jar w katalogu $SRC_DIR"; exit 1
fi
echo "Launcher: $(basename "$JAR")"

# 2. Architektura procesora
case "$(uname -m)" in
  x86_64)  ARCH=x64 ;;
  aarch64) ARCH=aarch64 ;;
  *) echo "BLAD: nieobslugiwana architektura $(uname -m)"; exit 1 ;;
esac

mkdir -p "$APP_DIR" "$BIN_DIR" "$DESK_DIR"

# 3. Przenosna Java 21 (Eclipse Temurin JRE) - tylko jesli jeszcze jej nie ma
if [ ! -x "$APP_DIR/java/bin/java" ]; then
  URL="https://api.adoptium.net/v3/binary/latest/21/ga/linux/$ARCH/jre/hotspot/normal/eclipse"
  TMP="$(mktemp -d)"
  echo "Pobieram Jave 21..."
  if command -v curl >/dev/null; then
    curl -fL -o "$TMP/jre.tar.gz" "$URL"
  else
    wget -O "$TMP/jre.tar.gz" "$URL"
  fi
  rm -rf "$APP_DIR/java"
  mkdir -p "$APP_DIR/java"
  tar -xzf "$TMP/jre.tar.gz" -C "$APP_DIR/java" --strip-components=1
  rm -rf "$TMP"
fi
"$APP_DIR/java/bin/java" -version

# 4. Kopia launchera
cp -f "$JAR" "$APP_DIR/launcher.jar"

# 5. Polecenie uruchamiajace
cat > "$BIN_DIR/mc-launcher" <<RUN
#!/usr/bin/env bash
cd "$APP_DIR"
exec "$APP_DIR/java/bin/java" -jar "$APP_DIR/launcher.jar" "\$@"
RUN
chmod +x "$BIN_DIR/mc-launcher"

# 6. Skrot w menu aplikacji
cat > "$DESK_DIR/mc-launcher.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Minecraft Launcher
Exec=$BIN_DIR/mc-launcher
Terminal=false
Categories=Game;
DESK

echo
echo "GOTOWE. Uruchom: $BIN_DIR/mc-launcher"
echo "albo z menu aplikacji: Minecraft Launcher"
