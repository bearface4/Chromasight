# Chromasight

A cross-platform Flutter application designed to assist individuals with color vision deficiencies by providing real-time color recognition, Ishihara testing, and Daltonization-based color correction.

---

## Features

- Real-time color detection using the device camera
- Ishihara test integration for identifying color blindness types
- Daltonization algorithm for real-time color correction
- Fast and reactive UI powered by Flutter and GetX
- Cross-platform support for Android and iOS

---

## Tech Stack

- **Flutter** – UI framework for cross-platform development
- **Dart** – Language compiled to native machine code
- **GetX** – Simplified state management and dependency injection
- **Custom Color Recognition Engine** – LAB color space + CIEDE2000 for accuracy

---

## How It Works

1. The phone camera captures live frames
2. Pixel data is converted from YUV → RGB → LAB color space
3. The detected color is matched against a predefined database
4. Daltonization filters are applied in real-time to enhance color differentiation

---

## Getting Started

Clone this repository:

```bash
git clone https://github.com/bearface4/Chromasight.git
cd Chromasight

Install dependencies:
flutter pub get

Run the app:
flutter run

