# Gym Log

Un'applicazione Flutter moderna per la gestione e il tracciamento degli allenamenti in palestra. Progettata per aiutare gli atleti a pianificare schede di allenamento personalizzate, monitorare i progressi e visualizzare statistiche dettagliate sulle performance.

## 📋 Caratteristiche Principali

- **Creazione Schede di Allenamento**: Crea piani di allenamento personalizzati con più giorni e esercizi multipli
- **Database Locale**: Utilizza SQLite per memorizzare dati offline con un set completo di esercizi predefiniti
- **Gestione Esercizi**: Database di esercizi categorizzati per gruppi muscolari (petto, dorsali, spalle, gambe, etc.)
- **Tracciamento Set**: Registra ripetizioni, pesi e unità di misura personalizzabili per ogni set
- **Visualizzazione Progressi**: Grafici e statistiche per monitorare i miglioramenti nel tempo
- **UI/UX Moderna**: Design dark theme con interfaccia intuitiva Material Design 3

## 🏗️ Architettura del Progetto

```
lib/
├── main.dart                 # Entry point dell'applicazione
├── navigator.dart            # Gestione delle route e navigazione
├── theme_data.dart           # Tema personalizzato (dark mode)
│
├── models/                   # Modelli dati
│   ├── definition.dart       # Definizione esercizi
│   └── workout.dart          # Modelli WorkoutPlan, Workout, Exercise, WorkoutSet
│
├── screens/                  # Schermate principali
│   ├── home.dart            # Home page con progressi e statistiche
│   └── create_workout_plan.dart  # Creazione/modifica schede di allenamento
│
├── components/              # Widget riutilizzabili
│   ├── confirm_dialog.dart
│   ├── exercise_definition_tile.dart
│   ├── exercise_tile.dart
│   ├── input_field.dart
│   ├── last_workout_tile.dart
│   ├── setdata_input_field.dart
│   ├── snackbar.dart
│   └── workout_day_tile.dart
│
└── data/                    # Layer dati
    ├── db.dart             # Database helper e operazioni SQLite
    ├── chart.dart          # Componenti per grafici e visualizzazioni
    └── date_formatter.dart # Utility per formattazione date
```

## 🗄️ Struttura Database

Il database SQLite include tre tabelle principali:

### Tabella `exercises`
Memorizza i nomi degli esercizi disponibili
- Esercizi predefiniti per tutti i gruppi muscolari
- Possibilità di aggiungere esercizi personalizzati

### Tabella `groups`
Gruppi muscolari di riferimento:
- Petto, Dorsali, Spalle
- Bicipiti, Tricipiti, Avambracci
- Gambe, Polpacci
- Addominali

### Tabella `exercise_groups`
Relazione many-to-many tra esercizi e gruppi muscolari

## 📦 Dipendenze

```yaml
dependencies:
  flutter: SDK Flutter
  cupertino_icons: ^1.0.8    # Icone iOS-style
  sqflite: ^2.4.2            # Database SQLite locale
  fl_chart: ^1.1.1           # Libreria per grafici e visualizzazioni
  path: ^1.9.1               # Utility per gestione percorsi file
```

## 🚀 Getting Started

### Prerequisiti

- Flutter SDK (3.10.4 o superiore)
- Dart SDK (incluso con Flutter)
- Android Studio / VS Code con plugin Flutter
- Emulatore Android/iOS o dispositivo fisico

### Installazione

1. **Clona il repository**
   ```bash
   git clone <repository-url>
   cd gym_log_refactor
   ```

2. **Installa le dipendenze**
   ```bash
   flutter pub get
   ```

3. **Esegui l'applicazione**
   ```bash
   flutter run
   ```

### Build per Produzione

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## 💡 Funzionalità Implementate

### Gestione Schede di Allenamento

- Creazione di nuove schede con nome e note personalizzabili
- Aggiunta di giorni di allenamento multipli
- Inserimento esercizi con set configurabili
- Unità di misura flessibili:
  - Valore: Ripetizioni (Rep), Secondi (Sec), Minuti (Min)
  - Peso: Kilogrammi (Kg), Grammi (g), Libbre (Lb)

### Modello Dati

```dart
WorkoutPlan
  ├── name: String
  ├── notes: String?
  └── workouts: List<Workout>
      ├── name: String
      └── exercises: List<Exercise>
          ├── name: String
          └── sets: List<WorkoutSet>
              ├── value: int
              ├── weight: double?
              ├── valueUnit: String
              └── weightUnit: String
```

### Home Page

- Visualizzazione ultimo allenamento completato
- Progress tracker con percentuale completamento
- Grafico progressi nel tempo
- Quick action per iniziare nuovo allenamento
- Informazioni su prossimo allenamento pianificato

## 🎨 Design System

Il progetto utilizza un tema dark personalizzato:

- **Colore primario**: Rosso (`#E53935`)
- **Background**: Grigio scuro (`#1B1E25`)
- **Surface**: Grigio medio (`#292B33`)
- **Testo primario**: Bianco (`#EDEDED`)
- **Testo secondario**: Grigio chiaro (`#9E9E9E`)

## 🔧 Sviluppi Futuri

- [ ] Implementazione tracciamento allenamenti in tempo reale
- [ ] Sistema di notifiche e reminder
- [ ] Export/import schede in formato JSON
- [ ] Statistiche avanzate e grafici personalizzabili
- [ ] Integrazione con wearable devices
- [ ] Modalità offline completa con sincronizzazione cloud
- [ ] Condivisione schede con altri utenti
- [ ] Timer integrato per riposo tra le serie
- [ ] Storico completo degli allenamenti

## 📱 Piattaforme Supportate

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 📄 Licenza

Progetto privato - Non destinato alla pubblicazione su pub.dev

## 👤 Autore

Progetto sviluppato come refactor di gym_log per migliorare l'architettura e l'esperienza utente.

## 🤝 Contribuire

Questo è un progetto personale, ma suggerimenti e feedback sono sempre benvenuti!

---

**Nota**: Questo è un progetto in fase di sviluppo attivo. Alcune funzionalità potrebbero non essere completamente implementate.
