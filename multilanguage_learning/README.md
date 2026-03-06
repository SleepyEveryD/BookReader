# Project Context: AI PDF Reading App

## Project Goal

We are building an **AI-powered PDF reading app** designed mainly for **iPad and iPhone**.

The main feature is:

Users can import a PDF and interact with the text.

When a user selects:

* a **word** → show translation + grammar explanation
* a **sentence** → show sentence translation

The goal is to create a **language learning reading tool** similar to:

* Kindle vocabulary lookup
* LingQ
* Immersive Translate

But optimized for **PDF reading with AI assistance**.

---

# Target Platform

Primary:

* iPad
* iPhone

Development stack:

* Flutter
* OpenAI API (future)
* PDF viewer package

---

# Current Development Phase

We are building the **MVP (Minimum Viable Product)**.

The MVP will only include:

1. Import PDF
2. Display PDF
3. Select text
4. Send selected text to AI
5. Show translation popup

Advanced features will come later.

---

# Development Environment

Machine:

MacBook (Apple Silicon)

Installed tools:

* Flutter
* Xcode
* iOS Simulator
* CocoaPods

Flutter doctor status:

Flutter: installed
Xcode: installed
iOS Simulator: installed

Android toolchain: not needed

---

# Project Folder

Project name:

multilanguage_learning

Flutter project structure:

lib/
main.dart

ios/
android/
macos/
web/

---

# MVP Feature Plan

Core features:

1️⃣ Import PDF file
2️⃣ Display PDF document
3️⃣ Allow text selection
4️⃣ Detect selected text
5️⃣ Send text to AI translation API
6️⃣ Show popup with translation

---

# Future Features (Not in MVP)

Word dictionary explanation

Grammar breakdown

Vocabulary list

AI sentence explanation

Offline cache

Highlighting system

User accounts

---

# TODO List

Environment Setup

[x] Install Flutter
[x] Configure Flutter PATH
[x] Install Xcode
[x] Install iOS Simulator
[x] Install CocoaPods
[x] Verify with flutter doctor

Development

[ ] Add PDF viewer package
[ ] Build PDF reading screen
[ ] Enable text selection
[ ] Detect selected word/sentence
[ ] Connect OpenAI API
[ ] Display translation popup

Testing

[ ] Test on macOS desktop
[ ] Test on iOS simulator
[ ] Test PDF import

---

# Planned Code Structure

lib/

main.dart

screens/
home_screen.dart
pdf_reader_screen.dart

services/
ai_service.dart

widgets/
translation_popup.dart

utils/
text_detector.dart

---

# App Flow

User opens app

↓

User imports a PDF

↓

PDF reader screen opens

↓

User selects text

↓

App detects selection

↓

Send text to AI API

↓

Show translation popup

---

# Current Next Step

Implement **PDF viewer** in Flutter using:

syncfusion_flutter_pdfviewer
