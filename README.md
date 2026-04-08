# 🛍️ ShopSense AI — Customer Purchase Prediction System

An end-to-end Machine Learning system that predicts whether a customer will purchase a product based on demographic data. The project includes a trained ML model, a FastAPI backend, and a fully functional iOS app built using SwiftUI.

---

## 🚀 Project Overview

ShopSense AI is designed to simulate a real-world ML product:

- Takes customer input (Age, Salary, Gender)
- Predicts purchase behavior using a trained ML model
- Provides real-time predictions via API
- Integrated with an iOS mobile application

---

## 🧠 Machine Learning

### Model Pipeline

- Data preprocessing (scaling, encoding)
- Feature engineering using pipelines
- Model training using:
  - Logistic Regression
  - Random Forest

- Hyperparameter tuning using GridSearchCV

### Final Model Performance

| Metric           | Score |
| ---------------- | ----- |
| Train Accuracy   | ~78%  |
| Test Accuracy    | ~67%  |
| Cross Validation | ~76%  |

### Key Learnings

- Real-world data contains noise
- Overfitting must be handled carefully
- Hyperparameter tuning improves generalization
- Perfect accuracy is not always desirable

---

## 🌐 Backend (FastAPI)

- Built REST API using FastAPI
- Endpoint: `/predict`
- Accepts JSON input and returns prediction

### Sample Request

```json
{
  "Gender": "Male",
  "Age": 45,
  "EstimatedSalary": 80000
}
```

### Sample Response

```json
{
  "prediction": 1,
  "result": "Will Purchase"
}
```

---

## 📱 iOS Application (SwiftUI)

Built a clean and responsive iOS app with:

- Input fields for Age, Salary, Gender
- API integration using URLSession
- MVVM architecture
- Keyboard handling using FocusState
- Loader and error handling

### Features

- Real-time prediction
- Clean UI design
- Loading indicator
- Input validation
- Smooth UX interactions

---

## 🏗️ Architecture

```
iOS App (SwiftUI)
        ↓
FastAPI Backend
        ↓
Trained ML Model (scikit-learn)
```

---

## 📂 Project Structure

```
shopsense-ai/
│
├── api/
│   └── app.py
│
├── model/
│   └── model.pkl
│
├── ios-app/
│   └── SwiftUI Code
│
├── notebooks/
│   └── training.ipynb
│
├── requirements.txt
└── README.md
```

---

## 🎥 Demo

👉 [Watch Demo Video](https://example.com/demo-video)

_(Replace with your actual video link)_

---

## 📸 Screenshots

<p align="center">
  <b>iOS app showing input, prediction result, and loading state</b>
</p>
### 🔹 Input Screen

![Input Screen]
<img src="assets/screenshots/input.png" width="260" height="540"/>

### 🔹 Prediction Result

![Result Screen]
<img src="assets/screenshots/result.png" width="260" height="540"/>

### 🔹 Loading State

![Result Screen]
<img src="assets/screenshots/result.png" width="260" height="540"/>

_(Replace with actual screenshots later)_

---

## ⚙️ Setup Instructions

### Backend

```bash
pip install -r requirements.txt
uvicorn api.app:app --reload
```

---

### iOS App

- Open project in Xcode
- Replace API URL with your backend URL
- Run on simulator or device

---

## 💼 Deployment

- Backend tested locally and prepared for cloud deployment
- Previously deployed using cloud platforms (Render / Railway)
- Can be deployed easily using FastAPI-compatible hosting

---

## 🧠 Key Highlights

- End-to-end ML system (data → model → API → mobile app)
- Real-world debugging and problem solving
- Production-style architecture
- Mobile + ML integration (rare and valuable skill)

---

## 🚀 Future Improvements

- Deploy API permanently on cloud
- Add user analytics dashboard
- Store prediction history
- Improve model with larger dataset
- Add authentication

---

## 👨‍💻 Author

Akshay Kumar

---

## ⭐ If you found this useful, consider giving a star!
