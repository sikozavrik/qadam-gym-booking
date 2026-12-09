# Qadam — Multi-Studio Gym Booking System

- **Lecture / Practice Time:** Thursday, 14:00 (Week 15 Defense)
- **Group Number & Name:** Group No. 2 — Information Systems (IIS)
- **Team Number:** Team 2
- **Project Name:** Qadam — Multi-Studio Gym Booking System
- **Repository:** https://github.com/sikozavrik/qadam-gym-booking

## Team Contributions

| Student ID | GitHub Username | Contribution |
| :--- | :--- | :--- |
| `25B150373` | `sikozavrik` | PostgreSQL database integration with backend and frontend (`models.py`), `SELECT ... FOR UPDATE` row-level booking concurrency lock, `passlib` password hashing, full card payment flow (Luhn validation, payment history), and end-to-end user flow testing |
| `25B150367` | `Aydddon` | FastAPI REST API endpoints (`/studios`, `/workouts`, `/bookings`, `/users/{id}/freeze`), user profiles, QR-code booking generation and single-use admin check-in flow, Admin CRUD operations, and backend API tests (`test_upgrades.py`) |
| `25B150375` | `symbat07s-art` | Frontend UI/UX implementation in React + Tailwind CSS (`App.jsx`), Qadam Streak gamification feature (`1 qadam алға`), rank progression bar, achievement badges system, Top-10 leaderboard, multi-language switcher (EN/RU), and multi-entity search |
| `25B152276` | `omirzhank` | Server configuration (`database.py`), Redis caching with automatic in-memory fallback for studio schedules (`qadam_upgrades.py`), automated workout reminder background worker, system diagrams (`docs/`), and repository documentation |

## What the System Does

Qadam is a multi-studio fitness SaaS web application that allows members to access multiple sports facilities (`Gym`, `Yoga`, `CrossFit`, `Swimming`) under a single subscription pass.

Key capabilities:
- **Authentication & Role-Based Access:** Registration and login with `passlib` (`pbkdf2_sha256`) password hashing and separate `user` and `admin` roles.
- **Concurrency-Safe Workout Booking:** Real-time class seat tracking protected by PostgreSQL row-level locking (`SELECT ... FOR UPDATE`) and database `CHECK` / partial `UNIQUE` constraints to prevent double-booking on the final available spot.
- **Subscription & Payment Flow:** 1-month and 3-month subscription plans with client- and server-side Luhn card validation, payment history persistence (storing only the last 4 digits), and one-click subscription freeze/unfreeze.
- **QR-Code Check-In:** Unique `QADAM-...` QR code generation upon booking and single-use QR validation in the Admin Panel.
- **Qadam Streak Gamification (`1 qadam алға`):** Confirmed visits increment the user's Qadam counter, track consecutive weekly streaks, unlock ranks (`Новичок` to `Легенда`), award achievement badges, and update a Top-10 leaderboard.
- **Caching & Automated Reminders:** Redis schedule caching (with automatic in-memory fallback) and a background worker that triggers upcoming workout reminders.

## Demo Components Status

| Component | Status | Implementation Details |
| :--- | :--- | :--- |
| **5+ Core Functions** | Works | Authentication (register/login), Multi-studio catalog, Concurrency-safe booking & cancellation, Card payment & subscription freeze, Single-use QR check-in, Qadam Streak & leaderboard, Redis caching & reminders |
| **Multi-language Support** | Works | Bilingual `EN / RU` interface switcher across navigation, studio catalog, schedule, subscription, progress, and admin views (with Kazakh brand terminology `Qadam` / `1 qadam алға`) |
| **Search Function** | Works | Real-time search across studios (name/address/category), workouts (title/trainer/studio), and bookings (workout title/QR code) |
| **Admin Panel** | Works | Role-protected Admin Dashboard with live metrics, QR check-in scanner, and full CRUD (`Create`, `Read`, `Update`, `Delete`) for partner studios and scheduled workouts |

## Repository Structure

```text
qadam-gym-booking/
├── README.md                  # Project overview, team contributions, setup guide, component statuses
├── AI_USAGE.md                # Log of AI tools used, tasks, and human verification
├── .env.example               # Environment variable template (no real credentials)
├── .gitignore                 # Excludes venv, node_modules, .env, __pycache__, build artifacts
├── docs/                      # Aim, objectives, competitor analysis, SWOT, Use-Case & ER diagrams
├── seed/                      # Demo seed script/SQL for studios, workouts, and demo accounts
├── backend/                   # FastAPI server, SQLAlchemy models, Redis caching, pytest suite
└── frontend/                  # React + Vite + Tailwind CSS single-page application
How to Run the Project
Prerequisites
Python 3.12+

Node.js 20+ & npm

PostgreSQL 16 or 18

Redis 7+ (optional — the backend automatically falls back to an in-memory cache if Redis is not running)

1. Clone & Configure Environment
Bash
git clone [https://github.com/sikozavrik/qadam-gym-booking.git](https://github.com/sikozavrik/qadam-gym-booking.git)
cd qadam-gym-booking
cp .env.example .env
# Edit .env with your local PostgreSQL credentials
2. Start Backend (FastAPI)
Bash
cd backend
python -m venv venv
# Windows:
venv\Scripts\activate
# macOS/Linux:
source venv/bin/activate

pip install -r requirements.txt
uvicorn main:app --reload
The API will run at http://127.0.0.1:8000 (Swagger UI at http://127.0.0.1:8000/docs).

3. Seed Demo Data (Optional)
Bash
python seed/seed_data.py
(Run from the repository root with your virtual environment active and DATABASE_URL configured.)

4. Start Frontend (React + Vite)
Open a second terminal:

Bash
cd frontend
npm install
npm run dev
Open http://localhost:5173 in your browser.

Demo Accounts
Configure demo/test credentials via environment variables, the seed script (seed/), or UI registration (do not hardcode production passwords in the repository).
