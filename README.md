# 🎯 Hotspot Hosts – Experience Onboarding Assignment

## 📘 Overview
This Flutter application is built as part of the **Hotspot Hosts Assignment**.  
It includes two main functional screens — **Experience Type Selection** and **Onboarding Question** — along with an additional **custom animated Splash Screen**.

The app allows users to:
- Select multiple experiences fetched from an API.
- Provide descriptive text input for their choices.
- Record audio or video answers for onboarding questions.
- Navigate smoothly between screens with clean UI and animations.

---

## 🧩 Features Implemented

### 🌀 Splash Screen (Additional Feature)
- Custom splash screen with an **animated app logo**.
- Smooth transition animation before navigating to the Experience Selection screen.

---

### 1️⃣ Experience Type Selection Screen
#### ✅ Core Features:
- Fetches and displays a list of experiences from the provided API.
- Displays each experience card using its **`image_url`** as the background.
- Supports **multiple selections** and **deselection** of cards.
- Unselected cards appear in **grayscale**, while selected ones are in **full color**.
- Includes a **multi-line text field** with a **250-character limit**.
- Maintains **selected experience IDs** and **user input text** in the BLoC state.
- On clicking **Next**, logs the current state and navigates to the next screen.

#### 💡 Enhancements:
- Clean and well-spaced UI.
- Responsive layout and smooth card selection animations.

---

### 2️⃣ Onboarding Question Screen
#### ✅ Core Features:
- Includes a **multi-line text field** with a **600-character limit**.
- Supports **audio recording** with visible **waveform**.
- Supports **video recording**.
- Automatically hides audio/video record buttons when the respective asset is recorded.
- Provides options to:
  - **Cancel** while recording.
  - **Delete** recorded audio or video.

#### ⚙️ Optional (Future Enhancements):
- Audio/Video **playback** (planned).
- Animated **Next button width transition** when record buttons disappear.

---

## 🧱 Technical Stack

| Component | Technology Used |
|------------|-----------------|
| **Framework** | Flutter |
| **Language** | Dart |
| **Architecture** | BLoC (Business Logic Component) |
| **API Calls** | `http` package *(Dio not used)* |
| **Animations** | Flutter `AnimationController`, `Tween` |
| **State Management** | BLoC Pattern |
| **UI Fonts** | Google Fonts (Poppins, Inter, etc.) |
| **Platform Support** | Android, iOS |

---

## 🧠 State Management
- Implemented **BLoC architecture** for predictable and reactive UI updates.
- Each screen uses its own **Bloc**, with defined:
  - Events
  - States
  - BlocBuilder for rendering.

---

## 🎨 UI/UX Details
- **Responsive design** handles keyboard overlay and screen resizing.
- Follows consistent spacing, font usage, and padding based on the design file.
- Designed closely following the **provided Figma mockup** for pixel-perfect alignment.

---

## 🪄 Animations
### Implemented:
- **Splash Screen**: App logo fade and scale animation.
- **Card Selection**: Smooth highlight animation when selecting/deselecting experience cards.

### Planned:
- **Onboarding Screen**: Animate **Next button** when record buttons disappear.