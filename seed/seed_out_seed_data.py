"""Seed script for Qadam Gym Booking System demo data."""

import os
from datetime import datetime, timedelta, timezone

from sqlalchemy import create_engine, text
from sqlalchemy.orm import sessionmaker


def get_database_url() -> str:
    return os.getenv(
        "DATABASE_URL",
        "postgresql+psycopg2://postgres:CHANGE_ME@localhost:5432/qadam_db",
    )


def seed() -> None:
    engine = create_engine(get_database_url(), future=True)
    SessionLocal = sessionmaker(bind=engine, future=True)
    now = datetime.now(timezone.utc)

    with SessionLocal() as db:
        users = [
            ("+77770000000", "Qadam Admin", "admin", False, now + timedelta(days=365)),
            ("+77011112233", "Aruzhan K.", "user", False, now + timedelta(days=180)),
            ("+77059998877", "Daniyar M.", "user", False, now + timedelta(days=90)),
        ]
        for phone, full_name, role, is_frozen, sub_end in users:
            exists = db.execute(
                text("SELECT id FROM users WHERE phone = :phone"),
                {"phone": phone},
            ).scalar_one_or_none()
            if not exists:
                db.execute(
                    text(
                        """
                        INSERT INTO users (phone, full_name, password_hash, role, is_frozen, subscription_end)
                        VALUES (:phone, :full_name, :password_hash, :role, :is_frozen, :sub_end)
                        """
                    ),
                    {
                        "phone": phone,
                        "full_name": full_name,
                        "password_hash": "$2b$12$PLACEHOLDER_HASH_DO_NOT_USE_IN_PROD",
                        "role": role,
                        "is_frozen": is_frozen,
                        "sub_end": sub_end,
                    },
                )

        studios = [
            ("Qadam Gym Almaty", "Gym", "Abay Ave 44, Almaty"),
            ("Aura Yoga Space", "Yoga", "Baitursynov St 98, Almaty"),
            ("Nomad CrossFit Box", "CrossFit", "Satpayev St 22, Almaty"),
            ("Almaty Aqua Club", "Swimming", "Timiryazev St 42, Almaty"),
        ]
        for name, category, address in studios:
            exists = db.execute(
                text("SELECT id FROM studios WHERE name = :name"),
                {"name": name},
            ).scalar_one_or_none()
            if not exists:
                db.execute(
                    text(
                        """
                        INSERT INTO studios (name, category, address)
                        VALUES (:name, :category, :address)
                        """
                    ),
                    {"name": name, "category": category, "address": address},
                )

        workouts_spec = [
            ("Qadam Gym Almaty", "Functional Strength", 2, 16, 5),
            ("Aura Yoga Space", "Vinyasa Flow", 3, 12, 9),
            ("Nomad CrossFit Box", "WOD Endurance", 4, 16, 15),
            ("Almaty Aqua Club", "Morning Swim", 18, 10, 2),
        ]
        for studio_name, title, hours_ahead, max_spots, booked_spots in workouts_spec:
            studio_id = db.execute(
                text("SELECT id FROM studios WHERE name = :name"),
                {"name": studio_name},
            ).scalar_one_or_none()
            if studio_id is not None:
                exists = db.execute(
                    text(
                        "SELECT id FROM workouts WHERE studio_id = :studio_id AND title = :title"
                    ),
                    {"studio_id": studio_id, "title": title},
                ).scalar_one_or_none()
                if not exists:
                    db.execute(
                        text(
                            """
                            INSERT INTO workouts (studio_id, title, start_time, max_spots, booked_spots)
                            VALUES (:studio_id, :title, :start_time, :max_spots, :booked_spots)
                            """
                        ),
                        {
                            "studio_id": studio_id,
                            "title": title,
                            "start_time": now + timedelta(hours=hours_ahead),
                            "max_spots": max_spots,
                            "booked_spots": booked_spots,
                        },
                    )

        user_id = db.execute(
            text("SELECT id FROM users WHERE phone = :phone"),
            {"phone": "+77011112233"},
        ).scalar_one_or_none()
        workout_id = db.execute(
            text(
                """
                SELECT w.id FROM workouts w
                JOIN studios s ON w.studio_id = s.id
                WHERE s.name = 'Qadam Gym Almaty' AND w.title = 'Functional Strength'
                LIMIT 1
                """
            )
        ).scalar_one_or_none()
        if user_id is not None and workout_id is not None:
            exists_qr = db.execute(
                text("SELECT id FROM bookings WHERE qr_code = 'QADAM-DEMO-101'")
            ).scalar_one_or_none()
            if not exists_qr:
                db.execute(
                    text(
                        """
                        INSERT INTO bookings (user_id, workout_id, qr_code, status)
                        VALUES (:user_id, :workout_id, 'QADAM-DEMO-101', 'confirmed')
                        """
                    ),
                    {"user_id": user_id, "workout_id": workout_id},
                )

        db.commit()
    print("Seed completed successfully.")


if __name__ == "__main__":
    seed()
