#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Backend для Auto Magnet.
Запуск: python app.py
Сайт: http://localhost:8000
"""
from __future__ import annotations

import hashlib
import json
import mimetypes
import sqlite3
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import unquote, urlparse

BASE_DIR = Path(__file__).resolve().parent
DB_PATH = BASE_DIR / "automagnet.sqlite"
INDEX_PATH = BASE_DIR / "index_connected.html"


def db() -> sqlite3.Connection:
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    conn.execute("PRAGMA foreign_keys = ON")
    return conn


def sha256(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def get_json(handler: BaseHTTPRequestHandler) -> dict:
    length = int(handler.headers.get("Content-Length", "0") or 0)
    if not length:
        return {}
    raw = handler.rfile.read(length).decode("utf-8")
    return json.loads(raw or "{}")


def product_fitment(conn: sqlite3.Connection) -> dict[int, dict[str, list[str]]]:
    rows = conn.execute(
        """
        SELECT pf.product_id, cb.name AS brand, cm.name AS model
        FROM product_fitment pf
        JOIN car_models cm ON cm.id = pf.car_model_id
        JOIN car_brands cb ON cb.id = cm.brand_id
        ORDER BY cb.name, cm.name
        """
    ).fetchall()
    result: dict[int, dict[str, list[str]]] = {}
    for row in rows:
        result.setdefault(row["product_id"], {}).setdefault(row["brand"], []).append(row["model"])
    return result


def catalog_payload() -> dict:
    with db() as conn:
        categories = [r["name"] for r in conn.execute("SELECT name FROM categories ORDER BY id")]
        car_rows = conn.execute(
            """
            SELECT cb.name AS brand, cm.name AS model
            FROM car_brands cb
            JOIN car_models cm ON cm.brand_id = cb.id
            ORDER BY cb.name, cm.name
            """
        ).fetchall()
        car_models: dict[str, list[str]] = {}
        for row in car_rows:
            car_models.setdefault(row["brand"], []).append(row["model"])

        fitment = product_fitment(conn)
        rows = conn.execute(
            """
            SELECT p.id, p.name, p.article, p.brand, c.name AS category,
                   p.price, p.popular, p.tag, p.icon, p.image, p.description,
                   p.stock_qty
            FROM products p
            JOIN categories c ON c.id = p.category_id
            WHERE p.is_active = 1
            ORDER BY p.popular DESC, p.id ASC
            """
        ).fetchall()
        products = []
        for row in rows:
            item = dict(row)
            item["fitment"] = fitment.get(row["id"], {})
            products.append(item)

    return {
        "categories": ["Все"] + categories,
        "carModels": car_models,
        "products": products,
    }


class AutoMagnetHandler(BaseHTTPRequestHandler):
    server_version = "AutoMagnetHTTP/1.0"

    def end_headers(self) -> None:
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
        self.send_header("Access-Control-Allow-Headers", "Content-Type")
        super().end_headers()

    def send_json(self, data: dict, status: int = 200) -> None:
        payload = json.dumps(data, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(payload)))
        self.end_headers()
        self.wfile.write(payload)

    def send_file(self, path: Path) -> None:
        if not path.exists() or not path.is_file():
            self.send_error(404, "File not found")
            return
        content_type = mimetypes.guess_type(str(path))[0] or "application/octet-stream"
        data = path.read_bytes()
        self.send_response(200)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_OPTIONS(self) -> None:
        self.send_response(204)
        self.end_headers()

    def do_GET(self) -> None:
        parsed = urlparse(self.path)
        path = unquote(parsed.path)

        if path in ("/", "/index.html"):
            self.send_file(INDEX_PATH)
            return
        if path == "/api/catalog":
            self.send_json(catalog_payload())
            return
        if path == "/api/health":
            self.send_json({"ok": True, "database": DB_PATH.name})
            return

        # Статика: изображения, favicon и другие файлы рядом с сайтом.
        safe = Path(path.lstrip("/"))
        if ".." in safe.parts:
            self.send_error(400, "Bad path")
            return
        self.send_file(BASE_DIR / safe)

    def do_POST(self) -> None:
        parsed = urlparse(self.path)
        path = parsed.path

        try:
            data = get_json(self)
        except Exception:
            self.send_json({"ok": False, "error": "Некорректный JSON"}, 400)
            return

        if path == "/api/register":
            name = str(data.get("name", "")).strip()
            email = str(data.get("email", "")).strip().lower()
            password = str(data.get("password", ""))
            if not name or not email or len(password) < 4:
                self.send_json({"ok": False, "error": "Заполните имя, email и пароль минимум 4 символа"}, 400)
                return
            try:
                with db() as conn:
                    cur = conn.execute(
                        "INSERT INTO users(name, email, password_hash, role) VALUES (?, ?, ?, 'customer')",
                        (name, email, sha256(password)),
                    )
                    user_id = cur.lastrowid
                self.send_json({"ok": True, "user": {"id": user_id, "name": name, "email": email}})
            except sqlite3.IntegrityError:
                self.send_json({"ok": False, "error": "Пользователь с таким email уже есть"}, 409)
            return

        if path == "/api/login":
            email = str(data.get("email", "")).strip().lower()
            password = str(data.get("password", ""))
            with db() as conn:
                user = conn.execute(
                    "SELECT id, name, email, role FROM users WHERE email = ? AND password_hash = ?",
                    (email, sha256(password)),
                ).fetchone()
            if not user:
                self.send_json({"ok": False, "error": "Неверный email или пароль"}, 401)
                return
            self.send_json({"ok": True, "user": dict(user)})
            return

        if path == "/api/orders":
            user = data.get("user") or {}
            items = data.get("items") or []
            if not user or not items:
                self.send_json({"ok": False, "error": "Нужен пользователь и товары корзины"}, 400)
                return
            user_id = user.get("id")
            with db() as conn:
                product_ids = [int(i.get("id")) for i in items if i.get("id")]
                placeholders = ",".join("?" for _ in product_ids) or "0"
                products = {
                    row["id"]: row for row in conn.execute(
                        f"SELECT id, name, article, price FROM products WHERE id IN ({placeholders})",
                        product_ids,
                    )
                }
                total = 0
                clean_items = []
                for item in items:
                    pid = int(item.get("id"))
                    qty = max(1, int(item.get("qty", 1)))
                    product = products.get(pid)
                    if not product:
                        continue
                    total += product["price"] * qty
                    clean_items.append((product, qty))
                if not clean_items:
                    self.send_json({"ok": False, "error": "В корзине нет действительных товаров"}, 400)
                    return
                cur = conn.execute(
                    """
                    INSERT INTO orders(user_id, customer_name, customer_email, total_amount)
                    VALUES (?, ?, ?, ?)
                    """,
                    (user_id, user.get("name", "Клиент"), user.get("email", ""), total),
                )
                order_id = cur.lastrowid
                for product, qty in clean_items:
                    conn.execute(
                        """
                        INSERT INTO order_items(order_id, product_id, product_name, article, price, quantity)
                        VALUES (?, ?, ?, ?, ?, ?)
                        """,
                        (order_id, product["id"], product["name"], product["article"], product["price"], qty),
                    )
            self.send_json({"ok": True, "orderId": order_id, "total": total})
            return

        self.send_json({"ok": False, "error": "Неизвестный endpoint"}, 404)


def main() -> None:
    if not DB_PATH.exists():
        raise SystemExit(f"Не найдена база данных: {DB_PATH}")
    if not INDEX_PATH.exists():
        raise SystemExit(f"Не найден файл сайта: {INDEX_PATH}")
    address = ("0.0.0.0", 8000)
    print("Auto Magnet запущен: http://localhost:8000")
    ThreadingHTTPServer(address, AutoMagnetHandler).serve_forever()


if __name__ == "__main__":
    main()
