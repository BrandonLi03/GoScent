# GoScent Application - AI Coding Agent Instructions

## Project Overview

**GoScent** is a Flutter-based IoT control application for an automated air freshener robot. The app communicates with hardware via MQTT pub/sub messaging to control spraying, movement, and operational modes.

### Key Architecture Patterns

1. **MQTT-Centric Communication**: All device control flows through `MQTTService` (lib/services/mqtt_services.dart)
   - Connects to EMQX broker (z661c76b.ala.asia-southeast1.emqxsl.com:8883) with SSL/TLS
   - Publishes to topics: `GoScent/mode`, `GoScent/spray`, `GoScent/direction`, `GoScent/timer`
   - Requires certificate file: `assets/emqxsl-ca.crt`
   - Authentication: Username `Enden`, Password `R@ndoml1`

2. **Stateful Screen Design**: HomeScreen uses `StatefulWidget` to manage local state (mode, timer)
   - State updates trigger MQTT publishes immediately via methods like `modeChange()`, `sprayNowPressed()`
   - No state management framework (Provider/Riverpod) - simple setState pattern

3. **Styling System**: Centralized design system in `lib/style/`
   - `color.dart`: Single `AppColorStyles` ThemeData instance with fixed colorScheme
   - `font.dart`: GoogleFonts-based text styles (RobotoCondensed) stored as static properties
   - **Pattern**: Import both `AppColorStyles` and `AppTextStyles` when building UI

### Data Flow

```
UI User Action → HomeScreen method (e.g., modeChange())
  → setState() updates local state
  → mqtt.publish(topic, message)
  → MQTTService formats and sends to broker
  → MQTT listener logs received messages (see mqtt_services.dart:57-63)
```

### Critical Developer Workflows

#### Running the Application
```powershell
# Get dependencies
flutter pub get

# Run on connected device/emulator
flutter run

# Run with verbose logging (useful for MQTT debugging)
flutter run -v
```

#### Testing MQTT Connection
- The app logs connection status and publishes with prefixes: 📤 (publish), 📩 (receive), ✅ (connected), ❌ (error)
- If connection fails, check credentials in `mqtt_services.dart:connect()` and certificate in `assets/`
- `client.autoReconnect = true` handles brief disconnections automatically

#### Building for Release
```powershell
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

### Code Organization & Conventions

| Directory | Purpose |
|-----------|---------|
| `lib/screens/` | UI screens (currently HomeScreen, splash_screen.dart unused) |
| `lib/services/` | MQTT service and other integrations |
| `lib/style/` | Centralized colors and text styles |
| `assets/` | Static files (SSL certificate for MQTT) |

### Common Patterns & What to Avoid

**DO:**
- Use `AppColorStyles.colorScheme.primary` for primary brand color (deep blue #034A76)
- Use `AppTextStyles.Title1` / `AppTextStyles.TextButton1` for consistent typography
- Publish MQTT messages in response to user actions with clear topic paths
- Add debug prints prefixed with emoji (📤, 📩, ✅, ❌) for visibility

**AVOID:**
- Direct hex colors in widgets - always reference `AppColorStyles`
- Hardcoding font sizes/families - use `AppTextStyles` static properties
- Blocking MQTT operations on UI thread - keep `connect()` and `publish()` calls simple
- Removing `mqtt.connect()` from `initState()` without understanding reconnection logic

### External Dependencies

- **flutter**: SDK constraint ^3.5.4
- **mqtt_client**: ^10.0.0 (Pub/Sub messaging)
- **google_fonts**: ^6.2.1 (RobotoCondensed typography)
- **cupertino_icons**: ^1.0.8 (iOS-style icons)

### Known Quirks

1. **Spray timer converts minutes to seconds**: `sendTimerToMQTT(minutes)` multiplies by 60 before publishing to `GoScent/timer`
2. **Movement buttons use gesture detection**: `onTapDown`/`onTapUp`/`onTapCancel` allow press-and-hold behavior; releasing sends "Stop"
3. **No backward movement UI**: Line 167 in home_screen.dart has movement button commented out
4. **Certificate loading at runtime**: `rootBundle.load('assets/emqxsl-ca.crt')` must succeed or connection fails
5. **Auto-reconnect enabled**: MQTT client attempts reconnection if broker becomes unavailable

### Integration Points

- **Device Hardware**: Controlled via MQTT topics published from HomeScreen
- **EMQX Broker**: External cloud MQTT service - ensure network access during testing
- **Material Design 3**: Uses `ColorScheme.fromSeed` in main.dart for theming
