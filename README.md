# CivicLens
### AI-Powered Civic Issue Intelligence & Resolution Platform

> **Tagline:** *See the Problem. Understand the Impact. Prioritize the Solution.*  
> **CivicLens – Making Every Civic Issue Visible.**

---

## 🏛️ Executive Summary

**CivicLens** is an AI-powered smart city civic issue reporting and monitoring platform designed to transform unstructured citizen complaints into actionable, prioritized civic intelligence.

Citizens capture photographs of public infrastructure problems—such as potholes, pipe bursts, garbage accumulation, damaged streetlights, and broken public property. The platform automatically analyzes image characteristics with Computer Vision, validates image quality, identifies category and severity, captures geospatial coordinates, checks for duplicate complaints within a 120-meter proximity radius, and computes an automated weighted priority score to dispatch municipal maintenance units swiftly.

---

## 🚀 Key Features & Architectural Modules

### 1. 📷 AI-Powered Civic Issue Detection & Computer Vision
- **Supported Categories:**
  - `Road Damage`: Potholes, asphalt cracks, surface degradation, vehicle hazards.
  - `Water Infrastructure`: Ruptured pipelines, water seepage, flooded crossways.
  - `Waste Management`: Garbage overflows, uncollected trash, biohazard risks.
  - `Street Lighting`: Broken fixtures, exposed wiring, pedestrian corridor blackouts.
  - `Public Infrastructure`: Broken sidewalks, fallen guardrails, defaced benches.
- **Image Quality & Validity Assessment:** Edge sharpness scoring via Laplacian filtering, luminance/exposure thresholds, resolution validation.
- **Real-Time Pre-Submission Preview:** Instant category detection, confidence score (85–98%), detected feature tags, and preliminary severity estimation before the citizen clicks submit.

### 2. 📍 Geospatial Intelligence & Proximity Radar
- **One-Click Browser Geolocation:** Detects GPS coordinates with user permission.
- **Interactive OpenStreetMap / Leaflet Map:** Manual pin placement with draggable coordinates and reverse street location.
- **Color-Coded Priority Pins:** Dynamic pulse markers (Red for Critical, Orange for High, Amber for Medium, Green for Low).

### 3. ⚖️ Intelligent Mathematical Priority Engine
Implements the exact weighted scoring formula specified in Section 5.4:

$$P = (0.4 \times S) + (0.3 \times I) + (0.2 \times R) + (0.1 \times D)$$

Where:
- **$S$ = Severity Score (0–100):** Low: 25 | Medium: 50 | High: 75 | Critical: 95
- **$I$ = Public Safety Impact (0–100):** Flooding/Pipe burst: 85 | Road craters: 80 | Streetlight failure: 70 | Sanitation: 55 | Public furniture: 45
- **$R$ = Nearby Reports Clustered within 200m (0–100):** Evaluates local incident density
- **$D$ = Duration Elapsed (0–100):** Escalates unresolved issues over time
- **Priority Tiers:**
  - **Critical (80–100)**: Immediate emergency dispatch
  - **High (60–79)**: Priority scheduled dispatch
  - **Medium (40–59)**: Standard municipal queue
  - **Low (0–39)**: Routine maintenance

### 4. 🔍 Haversine Duplicate Complaint Detection
- Automatically queries existing active complaints within 120 meters using spherical Haversine distance calculations.
- Warns citizens if a complaint already exists nearby, displaying similarity score and distance in meters.
- Citizens can choose to link their report to prevent duplicate work orders or submit as independent reports.

### 5. 🔄 6-Stage Resolution Lifecycle & Audit Trail
Every complaint receives a tracking reference (e.g. `CIV-2026-1001`) and progresses through 6 traceable stages:
1. **Reported** &rarr; 2. **AI Analysis Completed** &rarr; 3. **Under Administrative Review** &rarr; 4. **Assigned to Maintenance Team** &rarr; 5. **Work in Progress** &rarr; 6. **Resolved**
- Status history logs every transition with timestamps, actor roles, notes, and resolution proof photos upon closure.

### 6. 📊 Municipal Command Center & Trend Analytics
- **Executive KPI Cards**: Total complaints, pending triage, critical issues count, average resolution SLA hours, resolution percentage.
- **Urgent AI Triage Queue**: High-visibility alert queue for issues with priority $\ge 60$.
- **Action Modals**:
  - Assign maintenance teams (displaying real-time crew active workloads).
  - Adjust & override priority scores ($S$ and $I$ sliders with dynamic recalculation).
  - Update lifecycle stages with official audit notes.
- **Analytics Visualizations (Recharts)**:
  - Donut Chart: Category distribution.
  - Bar Chart: Priority matrix distribution.
  - Area Chart: Weekly complaint inflow vs resolution throughput.
  - Horizontal Bar Chart: Department resolution SLA speed vs target.
  - Chronic Hotspots Table: Corridors with recurring pothole or water leak clusters.

### 7. 🛠️ Field Maintenance Team Portal
- Dispatched work order view with location directions, AI diagnosis, and severity level.
- One-click workflow: "Mark Work in Progress" &rarr; "Submit Completion Notes &amp; Proof Photo" &rarr; "Resolved".

### 8. 🏢 Super Administrator Portal
- Manage 5 municipal departments (`Roads & Infrastructure`, `Solid Waste`, `Street Lighting`, `Water Supply`, `Public Amenities`).
- Deploy and monitor rapid response crews, leaders, specialties, and contact details.

---

## 👥 Demo Personas (1-Click Switcher Available in UI)

A persistent **Persona Quick-Switcher** is built into the top navigation bar so you can instantly switch perspectives without retyping passwords:

| Persona Role | Demo Email | Password | Capabilities |
|---|---|---|---|
| **Citizen Reporter** | `citizen@civiclens.gov` | `password123` | Submit photo, GPS auto-detect, track personal reports, 6-stage stepper |
| **Municipal Administrator** | `admin@civiclens.gov` | `password123` | KPI dashboard, urgent triage, dispatch maintenance crews, adjust priority |
| **Field Maintenance Lead** | `maintenance@civiclens.gov` | `password123` | Assigned work orders, update status, upload resolution proof photo |
| **Super Administrator** | `superadmin@civiclens.gov` | `password123` | Department oversight, deploy new teams, system-wide analytics |

---

## 💻 Tech Stack

- **Frontend:** React 19, Vite 8, Tailwind CSS v4, Lucide React, Leaflet, React-Leaflet, Recharts
- **Backend:** Python 3.11, FastAPI, SQLAlchemy ORM, SQLite / PostgreSQL-ready, Pydantic, Pillow (Computer Vision & image processing), python-jose (JWT), passlib (PBKDF2/Bcrypt)
- **Maps:** Leaflet & OpenStreetMap (custom priority-coded SVG markers, no third-party API key required)

---

## ⚡ Quick Start Instructions

### Method 1: Using the Launch Scripts (Recommended)

Double click `start.bat` on Windows or execute in PowerShell:
```powershell
.\start.ps1
```

### Method 2: Manual Terminal Commands

#### 1. Backend Terminal:
```bash
cd backend
python -m uvicorn main:app --reload --host 127.0.0.1 --port 8000
```
- API Health Check: `http://127.0.0.1:8000/api/health`
- Interactive Swagger API Docs: `http://127.0.0.1:8000/docs`

#### 2. Frontend Terminal:
```bash
cd frontend
npm.cmd run dev
```
- Open browser at: `http://localhost:5173`

---

## 🧪 Verification & Acceptance Checklist

- [x] **FR01: Citizen registration & JWT authentication**
- [x] **FR02: Image-based civic complaint submission with drag & drop**
- [x] **FR03: AI Computer Vision classification across 5 supported civic categories**
- [x] **FR04: Automatic GPS capture + interactive Leaflet map pin placement**
- [x] **FR05: Mathematical priority scoring formula $P = 0.4S + 0.3I + 0.2R + 0.1D$**
- [x] **FR06: Haversine distance proximity duplicate complaint detection**
- [x] **FR07: Individual complaint tracking with 6-stage lifecycle stepper**
- [x] **FR08: Centralized municipal admin dashboard with urgent AI triage queue**
- [x] **FR09: Maintenance team work order assignment & resolution proof photo submission**
- [x] **FR10: Data analytics with charts for category, priority, department SLAs, and hotspots**
