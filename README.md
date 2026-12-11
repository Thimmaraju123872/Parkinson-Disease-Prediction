# 🧠 Early Detection of Parkinson’s Disease Using Machine Learning

NeuroAid is a clinical-grade diagnostic support platform that utilizes **12 ensemble deep learning models** and **Explainable AI (XAI)** to detect early signs of Parkinson’s Disease. It analyzes MRI scans (with GradCAM/LIME), voice recordings, handwriting, and clinical data.

---

## 🎥 Live Demo

Check out the live demonstration of  🧠 Early Parkinson’s Detection & Analysis via xAI in action:



[![Watch the demo](https://img.youtube.com/vi/-2Xy-vN9HwQ/0.jpg)](https://youtu.be/-2Xy-vN9HwQ)

> A quick walkthrough of the project in action.


> **Note:** Since the project is not yet deployed, watch the video above to see the features in real-time.

---

## ✨ Features

- **Multi-Modal Ensemble Analysis**: Combines predictions from 12 specialized models across MRI, Voice, Handwriting, and Clinical symptoms.
- **Explainable AI (XAI)**: Generates GradCAM heatmaps and LIME explanations for MRI analysis to support clinical decision-making.
- **Integrated AI Assistant**: A unified Gemini AI chatbot for patient education and diagnostic guidance.
- **Persistent Analysis**: Base64-encoded session management ensures analysis results survive page refreshes.
- **Project Dockerization**: Fully containerized environment for consistent deployment across any infrastructure.
- **Medical Grade Reporting**: Generates detailed PDF reports with visualization overlays and risk assessments.

---

## 🛠 Tech Stack

- **Frontend:** React, TypeScript, TailwindCSS, Vite
- **Backend:** Flask (Python 3.10)
- **AI/ML Frameworks:** TensorFlow, PyTorch, Scikit-learn, XGBoost
- **XAI:** OpenCV, GradCAM, LIME (Superpixel segmentation)
- **LLM:** Google Gemini AI (Unified SDK)
- **DevOps:** Docker, Docker Compose, Nginx, Git LFS

---

## ⚙️ Quick Start (Windows - Recommended)

The complete project can be installed locally in `D:\ParkinsonAI` using the included PowerShell scripts.

### 1. Open the project folder
```powershell
cd D:\ParkinsonAI
```

### 2. Configure Environment
Create or edit `backend\.env` and add your Gemini API key if chatbot functionality is required:
```text
GEMINI_API_KEY=your_api_key_here
```

### 3. Install dependencies
```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\setup_windows.ps1
```

### 4. Run the application
```powershell
.\start_windows.ps1
```
- **Frontend**: [http://localhost:5173](http://localhost:5173)
- **Backend API**: [http://localhost:5000](http://localhost:5000)

---

## 🛠 Manual Installation (Development)

### Backend Setup
```bash
cd backend
python -m venv venv
source venv/bin/activate  # venv\Scripts\activate on Windows
pip install -r requirements.txt
python app.py
```

### Frontend Setup
```bash
# From the root directory
npm install
npm run dev
```

---

## 📁 Project Structure

```
.
├── backend/
│   ├── models/                  # 12 Ensemble Models (.pth, .pkl)
│   ├── uploads/                 # Storage for processing analysis
│   ├── app.py                   # Main Flask API
│   ├── ensemble_predictor.py    # Multi-model inference logic
│   ├── xai_visualizations.py    # GradCAM & LIME implementation
│   └── Dockerfile               # Backend container config
├── src/
│   ├── components/              # UI, Upload, & Result Visualizers
│   ├── contexts/                # Persisted Session Management
│   ├── pages/                   # Landing, Upload, & Chatbot pages
│   └── utils/                   # Centralized API clients
├── Dockerfile                   # Frontend container config (Nginx)
├── docker-compose.yml           # Full stack orchestration
├── nginx.conf                   # Reverse proxy configuration
└── README.md
```

---

## 📦 Model Files

The trained MRI, handwriting, voice, and clinical-data model files are supplied inside `backend/models/`. No external repository link is currently available for this MRIT project distribution.

---

## 🙌 Acknowledgements

We extend our sincere gratitude to our project guide, **Prof. Soumya B. J.**, for her valuable guidance, encouragement, and technical support throughout the development of this project.

**Project Team:**  
**Sheeba Fathima and Team**  
Department of Information Science and Engineering (ISE)  
Mysore Royal Institute of Technology (MRIT)

---

## 📜 License

This project is licensed under the MIT License.
