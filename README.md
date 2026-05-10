# DeepFake Detector 🕵️‍♂️📸

DeepFake Detector is a Flutter-based mobile application that uses a TensorFlow Lite machine learning model to analyze images and detect whether they are real or AI-generated/manipulated.

The app allows users to upload an image directly from their device gallery and performs on-device inference for fast and efficient deepfake detection.

---

## ✨ Features

* 📸 Select images directly from gallery
* 🤖 TensorFlow Lite model integration
* 🔍 Detect real vs fake/manipulated images
* ⚡ Fast on-device inference
* 📱 Simple and responsive Flutter UI
* 🧠 Image preprocessing before prediction
* 🔒 Offline detection support
* 🎨 Minimal and clean user interface

---

## 🛠️ Tech Stack

* **Flutter**
* **Dart**
* **TensorFlow Lite**
* **image_picker**
* **tflite_flutter**
* **image package**

---

## 🧠 How It Works

1. User selects an image from device gallery
2. The image is resized and preprocessed
3. Pixel values are normalized
4. The TensorFlow Lite model performs inference
5. The app predicts whether the image is:

   * ✅ Real
   * ⚠️ Fake / DeepFake

---

## 📸 Screenshots

> Add your application screenshots here

```md id="kkcq4p"
![Home Screen](screenshots/home.png)
![Image Detection](screenshots/detection.png)
![Prediction Result](screenshots/result.png)
```

---

## 🚀 Getting Started

### Prerequisites

Make sure you have installed:

* Flutter SDK
* Dart SDK
* Android Studio / VS Code
* Android Emulator or Physical Device

---

## 📦 Installation

Clone the repository:

```bash id="rmx5z9"
git clone https://github.com/your-username/deepfake-detector.git
```

Navigate into the project directory:

```bash id="nqnn91"
cd deepfake-detector
```

Install dependencies:

```bash id="0fb0dh"
flutter pub get
```

Run the application:

```bash id="vwj5mc"
flutter run
```

---

## 📂 Project Structure

```bash id="plx5t5"
lib/
│
├── main.dart
│
assets/
└── deepfake_detector.tflite
```

---

## 🧪 Machine Learning Pipeline

### Image Preprocessing

* Image decoding
* Resizing to `224x224`
* RGB extraction
* Pixel normalization

### Model Inference

The TensorFlow Lite model processes the image tensor and predicts the probability of manipulation.

---

## 🔮 Future Improvements

* Real-time camera detection
* Video deepfake analysis
* Confidence score visualization
* Better UI/UX enhancements
* Multi-model support
* Cloud-based model updates
* Detection history storage

---

## 🤝 Contributing

Contributions and suggestions are welcome.

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

---


## 💡 Educational Purpose

This project was developed for educational and learning purposes involving:

* Flutter development
* TensorFlow Lite integration
* Mobile machine learning
* Image preprocessing
* Deepfake detection systems
