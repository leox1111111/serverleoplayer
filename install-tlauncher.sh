#!/usr/bin/env bash
# Instalacja TLaunchera na Ubuntu bez sudo (wszystko w katalogu domowym).
# Uzycie: bash install-tlauncher.sh [sciezka/do/tlauncher.zip]
set -euo pipefail

ZIP="${1:-}"
if [ -z "$ZIP" ]; then
  for d in "$HOME/Pobrane" "$HOME/Downloads" "$PWD"; do
    [ -f "$d/tlauncher.zip" ] && ZIP="$d/tlauncher.zip" && break
  done
fi
[ -f "${ZIP:-}" ] || { echo "Nie znaleziono tlauncher.zip. Podaj sciezke: bash install-tlauncher.sh /sciezka/tlauncher.zip"; exit 1; }

APP="$HOME/.local/share/tlauncher"
BIN="$HOME/.local/bin"
mkdir -p "$APP" "$BIN" "$HOME/.local/share/applications"

# 1. Java 21 (JRE) do katalogu domowego, jesli systemowej nie ma
if command -v java >/dev/null 2>&1; then
  JAVA="$(command -v java)"
else
  if [ ! -x "$APP/jre/bin/java" ]; then
    echo "Pobieram Jave 21..."
    ARCH="$(uname -m)"; [ "$ARCH" = "x86_64" ] && ARCH="x64"
    [ "$ARCH" = "aarch64" ] && ARCH="aarch64"
    URL="https://api.adoptium.net/v3/binary/latest/21/ga/linux/$ARCH/jre/hotspot/normal/eclipse"
    TMP="$(mktemp -d)"
    if command -v curl >/dev/null 2>&1; then curl -fL "$URL" -o "$TMP/jre.tar.gz"
    else wget -O "$TMP/jre.tar.gz" "$URL"; fi
    rm -rf "$APP/jre"; mkdir -p "$APP/jre"
    tar -xzf "$TMP/jre.tar.gz" -C "$APP/jre" --strip-components=1
    rm -rf "$TMP"
  fi
  JAVA="$APP/jre/bin/java"
fi

# 2. Rozpakowanie zipa (unzip albo python3, jesli unzip nie ma)
echo "Rozpakowuje $ZIP..."
rm -rf "$APP/app"; mkdir -p "$APP/app"
if command -v unzip >/dev/null 2>&1; then unzip -q "$ZIP" -d "$APP/app"
else python3 -m zipfile -e "$ZIP" "$APP/app"; fi

JAR="$(find "$APP/app" -iname '*.jar' | head -n1)"
[ -n "$JAR" ] || { echo "W zipie nie ma pliku .jar"; exit 1; }

# 3. Komenda startowa i skrot w menu
cat > "$BIN/tlauncher" <<EOF
#!/usr/bin/env bash
cd "$APP/app"
exec "$JAVA" -jar "$JAR" "\$@"
EOF
chmod +x "$BIN/tlauncher"

cat > "$HOME/.local/share/applications/tlauncher.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=TLauncher
Exec=$BIN/tlauncher
Terminal=false
Categories=Game;
EOF

echo "Gotowe. Uruchom: $BIN/tlauncher  (albo z menu: TLauncher)"
