# 🛍️ ShopSense AI — Customer Purchase Prediction System

![Python](https://img.shields.io/badge/Python-3.11-blue)
![FastAPI](https://img.shields.io/badge/FastAPI-Backend-green)
![SwiftUI](https://img.shields.io/badge/iOS-SwiftUI-orange)
![Machine Learning](https://img.shields.io/badge/ML-Scikit--Learn-yellow)

---

## 🎯 Problem Statement

Businesses need to identify potential customers who are likely to purchase a product.
This project predicts customer purchase behavior based on demographic features like age, salary, and gender using machine learning.

---

## 💡 Why This Project?

- Helps businesses target high-value customers
- Improves marketing efficiency
- Demonstrates real-world ML system design
- Showcases end-to-end integration (ML + Backend + Mobile)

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

## 🏗️ System Architecture

```
iOS App (SwiftUI)
        ↓
FastAPI Backend (REST API)
        ↓
ML Model (scikit-learn Pipeline)
```

- iOS app collects user input
- FastAPI backend processes the request
- ML model predicts purchase behavior
- Result is returned and displayed in the app

---

## 🔄 Prediction Flow

1. User enters Age, Salary, Gender in iOS app
2. Data is sent to FastAPI backend
3. Backend converts input into DataFrame
4. Trained ML model predicts outcome
5. Result returned as JSON
6. iOS app displays prediction

---

## 📥 Model Input Features

- **Gender** → Categorical
- **Age** → Numeric
- **EstimatedSalary** → Numeric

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

<p align="center">
  <img src="assets/screenshots/input.png" width="260" height="540"/>
  <img src="assets/screenshots/result.png" width="260" height="540"/>
  <img src="assets/screenshots/result_part2.png" width="260" height="540"/>
</p>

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

- Backend tested locally and ready for deployment
- Experience with platforms like Render and Railway
- API can be deployed on FastAPI-compatible cloud services

> Note: Demo currently runs via local setup + recorded video

---

## ⚠️ Challenges Faced

- Handling model overfitting and improving generalization
- Ensuring feature consistency between training and API
- Debugging 500 Internal Server Errors in FastAPI
- Fixing model path issues during deployment
- Managing keyboard and UI state in SwiftUI

---

## 📚 Key Learnings

- Importance of preprocessing in ML pipelines
- Real-world debugging in API development
- Building scalable architecture (ML + Backend + Mobile)
- Implementing MVVM architecture in iOS apps
- Handling asynchronous API calls in SwiftUI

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
