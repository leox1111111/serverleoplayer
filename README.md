# serverleoplayer - Multiplayer Island Survival Game

**Survival game z czatem tekstowym i głosowym na Androidzie, iOS, Windowsie, Linuxie i Web.**

## 🎮 Cechy

- **Survival Mechanics**: Jedzenie, drewno, woda | Cykl dzień/noc (real-time, polska godzina)
- **Multiplayer Online**: Do 100 graczy na serwerze
- **Chat Hybrydowy**: Tekstowy + głosowy (Discord API)
- **PvP**: Gracze mogą walczyć między sobą
- **Nieskończona Gra**: Brak celu końcowego
- **Admin Panel**: Zmiana statystyk graczy, kick (bez banu)
- **Tester Console**: Logi real-time, komendy testerskie
- **Streamer Support**: Kontrola gry donatami (faza 2)
- **Cross-Platform**: Android, iOS, Windows, Linux, Web

## 📋 Architektura

```
Backend (Python + Flask + Firebase)
├── Auth System (tokenów)
├── Game State (real-time database)
├── Chat Engine (tekstowy + Discord Voice)
├── Admin API
└── Tester Console

Frontend
├── Kivy (Mobile - Android/iOS)
├── Kivy Desktop (Windows/Linux)
└── Web (React - w przyszłości)

Deployment
└── Railway (serwer darmowy)
```

## 🚀 Quick Start

### 1. Klonuj repo
```bash
git clone https://github.com/Leox1111111/serverleoplayer.git
cd serverleoplayer
```

### 2. Setup Backend
```bash
cd backend
pip install -r requirements.txt
python app.py
```

### 3. Setup Frontend (Kivy)
```bash
cd ../frontend/mobile
pip install -r requirements.txt
python main.py
```

## 📁 Struktura Projektu

```
serverleoplayer/
├── backend/
│   ├── app.py                 # Flask serwer
│   ├── auth.py               # System autentykacji
│   ├── game_state.py         # Stan gry (Firebase)
│   ├── chat.py               # Chat tekstowy
│   ├── voice.py              # Discord voice API
│   ├── admin.py              # Admin endpoints
│   ├── tester.py             # Tester console
│   ├── requirements.txt
│   └── config.py
├── frontend/
│   ├── mobile/
│   │   ├── main.py           # Kivy app
│   │   ├── screens/
│   │   ├── widgets/
│   │   └── requirements.txt
│   ├── web/                  # React (przyszłość)
│   └── desktop/              # Kivy desktop
├── database/
│   └── firebase_config.json  # Firebase config
├── docs/
│   ├── API.md
│   ├── SETUP.md
│   └── ARCHITECTURE.md
└── README.md
```

## 🔐 Role & Permissions

| Role | Permissions |
|------|------------|
| **Admin** | Zmiana statystyk, kick gracze, konsola |
| **Tester** | Logi, komendy testerskie, debugowanie |
| **Streamer** | Gra + panel donatów (faza 2) |
| **Player** | Gra + czat |

## 🎯 Phase 1 (MVP)

- [x] Struktura projektu
- [ ] Firebase setup
- [ ] Auth system
- [ ] Game state (statystyki graczy)
- [ ] Chat tekstowy
- [ ] Admin panel
- [ ] Tester console
- [ ] Kivy frontend basic

## 🎯 Phase 2

- [ ] Discord Voice API
- [ ] Streamer donaty
- [ ] OBS/Twitch integration
- [ ] Web frontend (React)

## 👨‍💻 Twórcy

- **Admin/Twórca**: Ty (Leox1111111)
- **Bracia**: Testerzy
- **Wszyscy**: Gracze

## 📝 Licencja

MIT

---

**Status**: 🔨 W budowie - Phase 1 MVP
