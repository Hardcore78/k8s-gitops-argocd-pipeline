import os
import psycopg2
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

DB_HOST = os.getenv("DB_HOST", "postgres")
DB_NAME = os.getenv("DB_NAME", "hello")
DB_USER = os.getenv("DB_USER", "hello")
DB_PASSWORD = os.getenv("DB_PASSWORD", "hello")


def get_connection():
    return psycopg2.connect(
        host=DB_HOST,
        database=DB_NAME,
        user=DB_USER,
        password=DB_PASSWORD,
    )


@app.get("/")
def root():
    return {"message": "Hello World API"}


@app.get("/message")
def message():
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("SELECT content FROM messages LIMIT 1;")
    msg = cur.fetchone()[0]
    cur.close()
    conn.close()

    return {"message": msg}
