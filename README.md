# ClaimWatch AI

An AI-powered insurance fraud detection system that leverages machine learning and advanced AI explanations to analyze insurance claims and identify potential fraudulent activities.

## 🚀 Features

- **Machine Learning Prediction**: Utilizes a trained Random Forest model to predict fraud probability based on claim data.
- **AI-Powered Explanations**: Integrates with Groq AI (Llama 3) to provide detailed, human-readable explanations for predictions.
- **User-Friendly Interface**: Streamlit-based web application for easy claim analysis.
- **RESTful API**: FastAPI backend for programmatic access.
- **Fallback Mechanism**: Rule-based explanations when AI service is unavailable.

## 🛠 Tech Stack

- **Backend**: Python, FastAPI, scikit-learn, joblib
- **Frontend**: Streamlit
- **AI Integration**: Groq API (Llama 3 model)
- **Data Processing**: Pandas, NumPy
- **Model**: Random Forest Classifier

## 📋 Prerequisites

- Python 3.8+
- Virtual environment (recommended)

## 🔧 Installation

1. **Clone the repository** (if applicable) or navigate to the project directory.

2. **Create and activate a virtual environment**:
   ```bash
   python -m venv venv
   venv\Scripts\activate  # On Windows
   # source venv/bin/activate  # On macOS/Linux
   ```

3. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

4. **Train the model** (if not already trained):
   ```bash
   cd backend
   python train_model.py
   cd ..
   ```

## 🚀 Usage

### Running the Application

You can use the provided batch files for easy startup:

- **Run Backend Only**: Double-click `backend_run.bat` or run:
  ```bash
  cd backend
  uvicorn main:app --reload
  ```

- **Run Frontend Only**: Double-click `frontend_run.bat` or run:
  ```bash
  cd frontend
  streamlit run app.py
  ```

- **Run Both Silently**: Double-click `run_all_silent.vbs` or use `run_all.bat`

### Manual Startup

1. **Start the Backend**:
   ```bash
   cd backend
   uvicorn main:app --reload
   ```
   The API will be available at `http://127.0.0.1:8000`

2. **Start the Frontend** (in a new terminal):
   ```bash
   cd frontend
   streamlit run app.py
   ```
   Open the provided URL in your browser.

### Using the Application

1. Enter claim details in the Streamlit interface:
   - Customer Age
   - Months as Customer
   - Policy Annual Premium
   - Insured Sex
   - Incident Severity
   - Property Damage
   - Police Report Available

2. Click "🔍 Analyze Claim" to get the prediction and AI explanation.

## 📡 API Usage

### Analyze Claim Endpoint

**POST** `/analyze-claim`

Request Body:
```json
{
  "data": {
    "age": 30,
    "months_as_customer": 120,
    "policy_annual_premium": 1200.0,
    "insured_sex": "MALE",
    "incident_severity": "Major Damage",
    "property_damage": "YES",
    "police_report_available": "NO"
  }
}
```

Response:
```json
{
  "prediction": "Legal Claim",
  "fraud_probability": 0.23,
  "explanation": "AI-generated explanation..."
}
```

## 📁 Project Structure

```
claimwatch-ai/
├── backend/
│   ├── main.py              # FastAPI application
│   ├── ai_analyzer.py       # Groq AI integration
│   ├── train_model.py       # Model training script
│   └── models/              # Trained model files
│       ├── fraud_model.pkl
│       ├── scaler.pkl
│       ├── label_encoders.pkl
│       └── feature_columns.pkl
├── frontend/
│   └── app.py               # Streamlit application
├── dataset/
│   └── insurance_claims.csv # Training dataset
├── requirements.txt         # Python dependencies
├── run_all.bat             # Batch file to run both services
├── backend_run.bat         # Batch file for backend
├── frontend_run.bat        # Batch file for frontend
└── README.md               # This file
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## ⚠️ Disclaimer

This tool is for educational and demonstrative purposes only. It should not be used as the sole basis for real insurance fraud investigations. Always consult with qualified professionals and use multiple verification methods.
