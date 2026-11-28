# AI-Based Online Exam Proctoring System

## 1. Project Overview

The AI-Based Online Exam Proctoring System is a web-based application developed to conduct online examinations and monitor student activities during exams.

The system uses Artificial Intelligence, computer vision and object detection techniques to identify suspicious activities during an examination.

It provides two main modules:

- **Student Module:** Allows students to log in, attend online examinations and view their results.
- **Admin Module:** Allows administrators to manage student information, view examination results and review recorded video and audio evidence.

## 2. Features

### Student Module
- Student registration and login
- Examination instructions
- Webcam and system checks
- Face verification
- Online examination
- Examination submission
- Result display

### AI-Based Proctoring
- Face detection and recognition
- Face liveness checking
- Head movement detection
- Multiple-face detection
- Mobile phone and object detection using YOLOv8
- Keyboard activity monitoring
- Window switching detection
- Background sound monitoring
- Violation detection and recording

### Admin Module
- View student details
- Add, update and delete student records
- View examination results
- Check student marks and trust scores
- View detected violations
- Access recorded videos through Video Links
- Play recorded audio through Audio Links
- Review evidence associated with examination violations

### Video and Audio Monitoring

During the examination, the system monitors student activities and records relevant evidence.

The administrator can:
- Open the Video Link to view the recorded violation video.
- Open the Audio Link to listen to the recorded audio.
- Review the recordings along with the corresponding violation details.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Main programming language |
| Flask | Backend web framework |
| MySQL | Database management |
| HTML | Webpage structure |
| CSS | Webpage styling |
| JavaScript | Frontend functionality |
| Bootstrap | Responsive user interface |
| OpenCV | Image and video processing |
| MediaPipe | Face and movement processing |
| YOLOv8 | Object detection |
| Dlib | Face-related processing |
| PyAutoGUI | Keyboard and screen monitoring |
| PyGetWindow | Active-window monitoring |

## 4. System Architecture

The system consists of a frontend, Flask backend, database and AI-based proctoring components.

The student interacts with the examination interface. The Flask backend manages login, examination operations and communication with the database. During the examination, the proctoring components monitor activities and identify possible violations.

The detected violations and examination results are stored for later review by the administrator.

```mermaid
flowchart TD
    A[Student / Admin] --> B[Web Application]
    B --> C[Flask Backend]

    C --> D[Student Module]
    C --> E[Admin Module]

    D --> F[Online Examination]
    F --> G[AI Proctoring System]

    G --> H[Face and Movement Detection]
    G --> I[YOLOv8 Object Detection]
    G --> J[Keyboard and Window Monitoring]
    G --> K[Audio Monitoring]

    H --> L[Violation Processing]
    I --> L
    J --> L
    K --> L

    L --> M[Save Violation Details]
    F --> N[Calculate Exam Results]

    M --> O[Video and Audio Evidence]
    M --> P[Violation Records]

    N --> Q[MySQL / Result Storage]
    P --> Q

    E --> R[View Student Results]
    E --> S[Review Violations]
    R --> Q
    S --> O
    S --> P
```

## 5. Working Flow

The application follows these steps during an online examination:

```mermaid
flowchart TD
    A([Start]) --> B[Open Web Application]
    B --> C[Student Login]
    C --> D[Read Exam Instructions]
    D --> E[Check Webcam and System]
    E --> F[Face Verification]
    F --> G[Start Online Examination]

    G --> H[Monitor Student Activities]
    H --> I[AI-Based Detection]
    I --> J{Violation Detected?}

    J -->|Yes| K[Record Violation]
    K --> L[Save Related Evidence]
    L --> M[Continue Examination]

    J -->|No| M
    M --> N{Exam Completed?}

    N -->|No| H
    N -->|Yes| O[Submit Examination]
    O --> P[Calculate Exam Marks]
    P --> Q[Calculate Trust Score]
    Q --> R[Store Examination Result]
    R --> S[Display Result]

    S --> T[Admin Reviews Results and Evidence]
    T --> U([End])
```

## 6. Trust Score Calculation

The system calculates the trust score based on the violation marks recorded during the examination.

**Formula:**

```text
Total Violation Marks = Sum of all violation marks

Trust Score = max(100 - Total Violation Marks, 0)
```

The current implementation marks the examination as `Fail(Cheating)` when the total violation marks reach 30 or more.

## 7. Video and Audio Evidence Storage

The application uses separate folders for storing monitoring evidence.

```text
static/
│
├── Profiles/
│   └── Student profile images
│
├── OutputVideos/
│   └── Recorded violation videos
│
└── OuputAudios/
    └── Recorded audio files
```

The administrator can access the available video and audio recordings through the links provided in the result details.

## 8. Project Structure

```text
AI-Proctor/
│
├── app.py
├── main.py
├── utils.py
├── requirements.txt
├── .env.example
├── .gitignore
│
├── database/
│   └── schema.sql
│
├── Haarcascades/
│
├── static/
│   ├── css/
│   ├── js/
│   ├── img/
│   ├── Profiles/
│   ├── OutputVideos/
│   └── OuputAudios/
│
├── templates/
│
├── result.json
├── violation.json
└── yolov8n.pt
```

## 9. Installation and Setup

### Requirements
- Windows
- Python 3.9–3.11
- MySQL or MariaDB
- Webcam
- Microphone
- FFmpeg

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd AI-Proctor
```

### Step 2: Create a Virtual Environment

```bash
python -m venv .venv
```

Activate it:

```powershell
.\.venv\Scripts\Activate.ps1
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Configure the Database

Create the required database and tables using:

```text
database/schema.sql
```

### Step 5: Configure Environment Variables

Copy `.env.example` to `.env`.

Add your MySQL database details and Flask secret key to the `.env` file.

### Step 6: Run the Application

```bash
python app.py
```

Open your browser and visit:

```text
http://127.0.0.1:5000
```

## 10. Application Output

The application provides:

- Student examination interface
- AI-based monitoring during examinations
- Violation records
- Examination marks and trust scores
- Video and audio evidence links for administrators
- Examination result management