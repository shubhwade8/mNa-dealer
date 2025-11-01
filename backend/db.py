import os
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker, Session, declarative_base
from typing import Generator

# Get database URL from environment
DATABASE_URL = os.getenv("DATABASE_URL", "sqlite:///./ma_deals.db")

# Handle special case for Render Postgres
if DATABASE_URL.startswith("postgres://"):
    DATABASE_URL = DATABASE_URL.replace("postgres://", "postgresql://", 1)

# Configure engine with proper settings
engine = create_engine(
    DATABASE_URL,
    pool_pre_ping=True,
    pool_size=5,
    max_overflow=10,
    pool_timeout=30,
    pool_recycle=1800,  # Recycle connections after 30 minutes
    connect_args={"check_same_thread": False} if DATABASE_URL.startswith("sqlite") else {}
)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()


def get_db() -> Generator[Session, None, None]:
	db = SessionLocal()
	try:
		yield db
	finally:
		db.close()


def init_db() -> None:
    from backend.models.models import Base as ModelsBase
    
    try:
        ModelsBase.metadata.create_all(bind=engine)
        # Indexes will be created automatically by SQLAlchemy based on model definitions
        # Explicit index creation can cause issues if indexes already exist
    except Exception as e:
        import logging
        logging.getLogger(__name__).warning(f"Database initialization warning: {e}")
