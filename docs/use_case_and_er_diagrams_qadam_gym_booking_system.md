# Use-Case & ER Diagrams — Qadam Gym Booking System

## 1. Use-Case Diagram

```mermaid
flowchart LR
    Member(["Member (User)"])
    Admin(["Administrator (Admin)"])
    System(["Background Reminder & Cache System"])

    subgraph Qadam ["Qadam Gym Booking System"]
        UC1["Register & Log In"]
        UC2["Browse Studios & Workouts (EN/RU)"]
        UC3["Search Studios, Workouts & Bookings"]
        UC4["Book / Cancel Workout (FOR UPDATE)"]
        UC5["Pay Subscription (POST /payments/card)"]
        UC6["Freeze / Unfreeze Subscription"]
        UC7["View QR Code & Qadam Streak / Leaderboard"]
        UC8["Validate Single-Use QR Check-In"]
        UC9["Manage Studios & Workouts (CRUD)"]
        UC10["Cache Schedules & Send Upcoming Reminders"]
    end

    Member --> UC1
    Member --> UC2
    Member --> UC3
    Member --> UC4
    Member --> UC5
    Member --> UC6
    Member --> UC7

    Admin --> UC1
    Admin --> UC8
    Admin --> UC9

    System --> UC10
```

## 2. Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    USERS ||--o{ BOOKINGS : makes
    USERS ||--o{ PAYMENTS : pays
    USERS ||--o| SUBSCRIPTIONS : holds
    STUDIOS ||--o{ WORKOUTS : hosts
    WORKOUTS ||--o{ BOOKINGS : has

    USERS {
        int id PK
        string email
        string password_hash
        string role
        int qadam_points
        int streak_weeks
    }

    SUBSCRIPTIONS {
        int id PK
        int user_id FK
        string plan_name
        string status
        boolean is_frozen
        datetime expires_at
    }

    STUDIOS {
        int id PK
        string name
        string category
        string address
    }

    WORKOUTS {
        int id PK
        int studio_id FK
        string title
        string trainer
        datetime starts_at
        int capacity
        int booked_count
    }

    BOOKINGS {
        int id PK
        int user_id FK
        int workout_id FK
        string qr_code
        string status
        datetime created_at
    }

    PAYMENTS {
        int id PK
        int user_id FK
        string plan_name
        int amount
        string card_last4
        datetime created_at
    }
```