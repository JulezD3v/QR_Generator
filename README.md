# 📱 Pinterest Quote QR Generator (Flutter)

A simple Flutter app that generates **QR codes pointing to random Pinterest quote pages**. Each time the user presses a button, the app selects a different quote topic (motivation, love, life, etc.) and encodes a valid Pinterest search URL into a QR code.

Scan the QR → Pinterest opens → fresh quote inspiration.

---

## ✨ Features

* Generates a **new QR code on every button press**
* QR codes always point to **valid Pinterest quote pages**
* Randomized quote topics (motivational, love, healing, discipline, etc.)
* Clean UI with system UI styling
* No backend required

---

## 🧠 How It Works

1. The app maintains a list of **quote-related topics**
2. On button press, one topic is picked **randomly**
3. The topic is URL-encoded and appended to Pinterest’s search URL
4. A QR code is generated from that URL using `qr_flutter`
5. Scanning the QR opens Pinterest with the selected quote feed

---

## 🔗 Example Generated URL

```
https://www.pinterest.com/search/pins/?q=motivational%20quotes
```
Each scan leads to a different Pinterest quotes feed depending on the topic.

---

## 🧰 Tech Stack

* **Flutter** (UI framework)
* **Dart** (logic)
* **qr_flutter** (QR code generation)

---

## 📦 Dependencies

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  qr_flutter: ^4.1.0
```

Then run:

```
flutter pub get
```

---

## 🚀 Getting Started

1. Clone the repository
2. Install dependencies
3. Run the app:

```
flutter run
```

4. Press **Generate Quote QR**
5. Scan the QR code with your phone

---

## 📸 Use Cases

* Daily motivation apps
* Quote kiosks / displays
* Wellness or mental health projects
* Event QR inspiration boards
* Learning demos for QR generation in Flutter

---

## 🔒 Notes & Limitations

* Pinterest content depends on user region and preferences
* Requires internet access when scanning
* QR links open Pinterest (app or browser)

---

## 🛠 Possible Enhancements(To be Used)

* Use specific Pinterest **boards** instead of search pages
* Add **categories selector** instead of random only
* Track QR scans (Firebase Dynamic Links)
* Save QR history locally
* Share QR as image

---

## 📄 License

MIT License — free to use, modify, and distribute.

---

## 👤 Author

Built with Flutter. Practical, simple, and expandable.

If you want this adapted for **specific boards, users, or analytics**, extend the logic — the foundation is already solid.
