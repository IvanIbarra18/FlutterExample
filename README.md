# 🎯 Flutter Hot Reload Demo

A simple Flutter app to demonstrate how **hot reload** works using Dart's JIT (Just-In-Time) compilation.

## 🚀 What is this?

This is a minimal Flutter project built to show how quickly you can update the UI without restarting the app.

Perfect for:

* Live coding demos
* Understanding Flutter basics
* Showing how fast development can be

## 🧱 Features

* Basic Flutter structure (`MaterialApp`, `Scaffold`, `AppBar`)
* Centered text widget
* Simple button interaction
* Real-time UI updates with hot reload

## ▶️ Getting Started

Make sure you have Flutter installed, then run:

```bash
flutter pub get
flutter run
```

## 🔥 Hot Reload Demo

While the app is running, try changing things like:

* Text content
* Font size
* Colors
* Add new widgets

Then save the file and watch the magic ✨

## 🧠 Why it works

Flutter uses Dart, which runs in **JIT (Just-In-Time)** mode during development.

This allows:

* Fast iteration
* Instant UI updates
* State preservation

In production, Dart switches to **AOT (Ahead-Of-Time)** for better performance.

## 💬 Example Changes

```dart
Text(
  'Hello, Flutter!',
  style: TextStyle(fontSize: 24),
)
```

Try updating it to:

```dart
Text(
  'Hot Reload is awesome!',
  style: TextStyle(fontSize: 40),
)
```

## 🎥 Demo Idea

Explain while coding:

> "I'm going to change the text and trigger hot reload. Notice how the app updates instantly without restarting."

## 📦 Tech Stack

* Flutter
* Dart

## 🧑‍💻 Authors

Jesus Ivan Ibarra
Luis Javier Arias

---

*Made for learning and demo purposes. Keep it simple, keep it fast.*
