#!/usr/bin/env bash
# Instalacja TLaunchera bez uprawnien admina (wszystko w ~/.local)
# Uzycie: bash install-tlauncher.sh /sciezka/do/TLauncher.jar
set -euo pipefail

JAR_SRC="${1:-}"
if [[ -z "$JAR_SRC" || ! -f "$JAR_SRC" ]]; then
  echo "Podaj sciezke do pliku .jar, np.: bash $0 ~/Pobrane/TLauncher.jar"
  exit 1
fi

APP_DIR="$HOME/.local/share/tlauncher"
JAVA_DIR="$APP_DIR/java"
BIN_DIR="$HOME/.local/bin"
DESK_DIR="$HOME/.local/share/applications"
mkdir -p "$APP_DIR" "$BIN_DIR" "$DESK_DIR"

# 1. Java: uzyj systemowej, jesli jest >= 21, inaczej pobierz lokalna (Temurin 21 JRE)
JAVA_BIN=""
if command -v java >/dev/null 2>&1; then
  VER=$(java -version 2>&1 | awk -F'"' '/version/ {print $2}' | cut -d. -f1)
  if [[ "${VER:-0}" -ge 21 ]]; then JAVA_BIN="$(command -v java)"; fi
fi

if [[ -z "$JAVA_BIN" ]]; then
  if [[ ! -x "$JAVA_DIR/bin/java" ]]; then
    case "$(uname -m)" in
      x86_64) ARCH=x64 ;;
      aarch64|arm64) ARCH=aarch64 ;;
      *) echo "Nieobslugiwana architektura: $(uname -m)"; exit 1 ;;
    esac
    echo "Pobieram Jave 21 (Temurin) do $JAVA_DIR ..."
    TMP=$(mktemp -d)
    URL="https://api.adoptium.net/v3/binary/latest/21/ga/linux/$ARCH/jre/hotspot/normal/eclipse"
    if command -v curl >/dev/null 2>&1; then
      curl -fL -o "$TMP/jre.tar.gz" "$URL"
    else
      wget -O "$TMP/jre.tar.gz" "$URL"
    fi
    rm -rf "$JAVA_DIR"; mkdir -p "$JAVA_DIR"
    tar -xzf "$TMP/jre.tar.gz" -C "$JAVA_DIR" --strip-components=1
    rm -rf "$TMP"
  fi
  JAVA_BIN="$JAVA_DIR/bin/java"
fi

# 2. Jar
cp -f "$JAR_SRC" "$APP_DIR/TLauncher.jar"

# 3. Polecenie startowe
cat > "$BIN_DIR/tlauncher" <<EOF
#!/usr/bin/env bash
exec "$JAVA_BIN" -jar "$APP_DIR/TLauncher.jar" "\$@"
EOF
chmod +x "$BIN_DIR/tlauncher"

# 4. Skrot w menu aplikacji
cat > "$DESK_DIR/tlauncher.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=TLauncher
Exec=$BIN_DIR/tlauncher
Icon=applications-games
Terminal=false
Categories=Game;
EOF
update-desktop-database "$DESK_DIR" >/dev/null 2>&1 || true

echo "Gotowe. Uruchom: z menu aplikacji (TLauncher) albo poleceniem: $BIN_DIR/tlauncher"
