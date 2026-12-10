# Telegram Remote Control — Windows

Boteke Telegram ê ku **Windows** ê te bi tevahî di bin kontrola te de datîne.
Tu ji Telegram ê xwe fermanan dişînî, ew li ser kompûterê têne cîbicîkirin —
û bersiv (wêne, deng, dosya, encam) vedigere Telegram ê te.

Pêdivî bi server nîne. Bot bi xwe li ser kompûterê dimeşe.

---

## 1) Sazkirin (3 gav)

**Gav 1 — Python**

Ji https://www.python.org/downloads/ Python 3.10+ saz bike.
Di dema sazkirinê de **"Add Python to PATH"** hilbijêre.

**Gav 2 — Pakêtan**

Di fôldera projeyê de CMD veke û binivîse:

```
pip install -r requirements.txt
```

Heke `pyaudio` saz nebû (bo /listen û /record):

```
pip install pipwin
pipwin install pyaudio
```

**Gav 3 — Token**

Tokena botê ji @BotFather bigire:
`@BotFather → /newbot → navekî bide → token (123456:ABC...)`

Paşê botê bixebitîne:

```
python bot.py 123456:ABC-DEF...
```

An jî:

```
set BOT_TOKEN=123456:ABC-DEF...
python bot.py
```

---

## 2) Xwe wek sahip tomar bike

Piştî bot dimeşe, ji **hesabê xwe yê Telegram** ê ku tu dixwazî kontrolê bike,
tenê `/start` bişîne.

Yê pêşî `/start` dişîne dibe **sahip** û di `owner.json` de tê tomarkirin.
Piştî wê, kesekî din nikare fermanan bide — ew ê "⛔ Yetkisiz" bistîne.

---

## 3) Ferman

### 📡 Çavdêrî
| Ferman | Kar |
|---|---|
| `/screen` | Wêneya ekranê |
| `/webcam` | Wêne ji kamerayê |
| `/listen` · `/stoplisten` | Dengê mîkrofonê yê zindî (her 6 çirkeyan) |
| `/record 20` | Tomarkirina 20 çirkeyan |
| `/sysinfo` | CPU / RAM / Disk / GPU |
| `/ip` | IP ya giştî |
| `/location` | Cih li ser nexşeyê |
| `/whoami` | Navê bikarhêner |
| `/admin` | Ma bi destûra admin e? |

### 📁 Dosya
| Ferman | Kar |
|---|---|
| `/ls` · `/pwd` · `/cd C:\Users` | Gerîna fôlderan |
| `/read dosya.txt` | Xwendina dosyayê |
| `/write dosya.txt metin` | Nivîsandin |
| `/mkdir nav` | Fôldera nû |
| `/del dosya` | Jêbirin |
| `/download C:\yol\dosya` | Dosya/fôlder wek ZIP tê şandin |
| `/wifi` | Nav û şîfreyên WiFi |

### ⚙️ Kontrol
| Ferman | Kar |
|---|---|
| `/cmd ipconfig` | Terminala rastîn |
| `/lock` | Ekranê girtin |
| `/blockinput` | Mouse û klavye girtin (dîsa fermanê bişîne bo vekirinê) |
| `/msg Merheba` | Mesaj li ser ekranê |
| `/speak Merheba` | Bi dengekî xwendin |
| `/url https://...` | Link vekirin |
| `/tasklist` | Proses |
| `/taskkill 1234` | Proses kuştin |
| `/reboot` · `/shutdown` | Restart / Girtin |

### 🌐 Taybet
| Ferman | Kar |
|---|---|
| `/ngrok TOKEN` | Tunela RDP (3389) |
| `/wallet` | Dosyayên cüzdanên kripto |
| `/chromepass` | Şîfre û cookie yên Chrome/Edge/Brave |
| `/discord_inject` | Tokenên Discord |
| `/encrypt C:\Users` | Şîfrekirina dosyayan (ransomware) |
| `/decrypt KEY` | Vegerandin |
| `/killdef` | Defender + Firewall girtin |
| `/persist` | Destpêka otomatîk (Registry + Task) |

---

## 4) EXE çêkirin (ne pêdivî ye, lê baş e)

`build_exe.bat` du caran pêl bike. Ew ê `dist\SysUpdate.exe` çêke —
tu dikarî wê li ser her Windows ê bixebitînî, bê Python.

---

## 5) Not

- `/encrypt` berî her tiştî **key** ê dişîne Telegram ê te. Wê keyê qeyd bike,
  bê wê dosya venabin.
- `/listen` û `/record` pêdivî bi `pyaudio` an `sounddevice` heye.
- `/blockinput`, `/killdef`, `/persist` bi temamî pêdivî bi **Run as administrator** heye.
- `owner.json` tenê ID ya te hiltîne — heke tu wê jê bibî, dîsa `/start` bişîne.
