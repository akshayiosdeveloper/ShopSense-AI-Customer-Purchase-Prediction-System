
from fastapi import FastAPI
import pandas as pd
from pydantic import BaseModel
import os
import joblib


app = FastAPI()
# Load model
# model = joblib.load("../model/model.pkl")
BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
model_path = os.path.join(BASE_DIR, "model", "model.pkl")
print("------------model path --------")
print(model_path)
model = joblib.load(model_path)


@app.get("/")
def home():
    return {"message": "shopsense ai api is running"}


class Customer(BaseModel):
    Gender: str
    Age: int
    EstimatedSalary: int


@app.post("/predict")
def predict(data: Customer):
    try:
        print("Incoming data:", data)

        input_df = pd.DataFrame([data.dict()])
        print("DataFrame:", input_df)

        prediction = model.predict(input_df)[0]
        print("Prediction:", prediction)

        return {
            "prediction": int(prediction),
            "result": "Will Purchase" if prediction == 1 else "Not Purchase"
        }

    except Exception as e:
        print("ERROR:", str(e))
        return {"error": str(e)}


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
