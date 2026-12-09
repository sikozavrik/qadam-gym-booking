AI Usage Log — Qadam Gym Booking System

This document records how AI tools were used during the development, testing, and documentation of Qadam (qadam-gym-booking), and how the team verified, modified, and took ownership of the resulting code and materials.

1. AI Tools Used

Claude — used for drafting backend/frontend code structure, concurrency/caching patterns, test templates, and documentation structure.

Gemini — used for reviewing edge cases, refining technical explanations, organizing documentation/reports, and checking workflow consistency.

2. How AI Was Used by Area

Database, Concurrency & Security (25B150373)

What AI provided: Initial SQLAlchemy model ideas, .with_for_update() row-locking patterns, passlib (pbkdf2_sha256) setup, and .gitignore / documentation drafts.

What we checked and changed: Tested concurrent booking requests on the last available spot to verify SELECT ... FOR UPDATE and database constraints (CHECK / partial UNIQUE), added checks for frozen/expired subscriptions and past workouts, ensured sensitive fields (password_hash, full card PAN/CVV) are never exposed or stored insecurely, and cleaned repository artifacts before pushing to main.

Backend API & Frontend Actions (25B150367)

What AI provided: Draft FastAPI route structures, status-transition logic for single-use QR check-in, and fetch/state handlers for UI actions.

What we checked and changed: Verified status transitions (confirmed -> visited / cancelled) so QR codes cannot be reused, added clear 400/404 responses, fixed React state merging on failed requests (res.ok check and safe state updates), and tested flows in Swagger UI and the browser.

Frontend UI, Gamification & Localization (25B150375)

What AI provided: React + Tailwind dark-theme layout ideas, Qadam Streak progress/badge concepts, and Luhn / MM-YY validation helpers.

What we checked and changed: Fixed layout and container placement issues (<nav> vs <main> and tab/card styling), tuned visit milestones and 1 qadam алға / EN-RU UI copy, and added input formatting and validation checks.

Performance, Payments, QA & Documentation (25B152276)

What AI provided: Redis cache read/write/invalidation helpers with fallback logic, reminder worker structure, POST /payments/card Luhn validation draft, pytest test templates, and documentation/diagram drafts.

What we checked and changed: Added in-memory fallback when Redis is not running, enforced server-side validation while storing only card_last4, expanded pytest tests for payment/cache/booking scenarios, fixed router startup ordering, and verified documentation against the actual repository.

3. Team Responsibility & Verification Rule

AI outputs were treated as drafts, not final answers.

Every team member reviewed their own code and commits, ran local checks/tests, removed secrets or temporary files, and is able to explain how their part of the system works during the defense.
