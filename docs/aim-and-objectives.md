Aim and Objectives — Qadam Gym Booking System

1. Project Aim

The aim of Qadam (qadam-gym-booking) is to develop a unified multi-studio fitness booking web application that enables members to discover sports studios, book classes safely under concurrent load, manage subscriptions and card payments, check in via single-use QR codes, and track progress through Qadam Streak (1 qadam алға), while giving administrators tools to manage studios, schedules, and check-ins.

2. Core Objectives

Multi-Studio Discovery & Search: Provide a catalog of partner sports studios and scheduled workouts (Gym, Yoga, CrossFit, Swimming) with real-time search across studios, workouts, and bookings.

Concurrency-Safe Booking & Cancellation: Implement transactional booking and cancellation logic in backend/ (main.py, models.py, database.py) using row-level locking (SELECT ... FOR UPDATE) and database constraints so simultaneous requests on the last spot cannot cause overbooking.

Subscription Lifecycle & Card Payments: Support subscription plans, subscription freeze/unfreeze actions, and card payment processing (POST /payments/card in backend/qadam_upgrades.py) with Luhn validation, expiration checks, and privacy-safe storage (card_last4 only).

Single-Use QR Check-In: Generate unique QADAM-... booking codes, render QR identifiers on HTML5 <canvas> (frontend/src/UpgradesPanel.jsx), and validate single-use check-ins in the Admin Panel so a QR code cannot be reused.

Gamification & Localization: Deliver the Qadam Streak (1 qadam алға) progression system, ranks, achievement badges, Top-10 leaderboard, and consistent EN / RU interface switching (frontend/src/App.jsx).

Caching, Reminders & Quality Assurance: Improve schedule read performance with TTL caching and cache invalidation plus an automatic in-memory fallback when Redis is unavailable (backend/qadam_upgrades.py), run background workout reminders, and verify behavior with automated pytest tests (backend/test_upgrades.py).
