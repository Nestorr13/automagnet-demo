Auto Magnet — сайт с подключенной базой данных SQLite

Файлы:
- app.py — backend/API на Python без внешних библиотек
- index_connected.html — обновленный сайт, который получает данные из /api/catalog
- automagnet.sqlite — база данных SQLite
- automagnet_schema_seed.sql — SQL-схема и начальные данные

Как запустить:
1. Положите эти файлы в одну папку.
2. Откройте терминал в этой папке.
3. Запустите:
   python app.py
4. Откройте в браузере:
   http://localhost:8000

Проверка API:
- http://localhost:8000/api/health
- http://localhost:8000/api/catalog

Тестовый вход:
- admin@automagnet.example / admin123
- client@automagnet.example / client123

Что подключено к базе:
- каталог товаров;
- категории;
- марки и модели автомобилей;
- совместимость товаров с автомобилями;
- регистрация пользователей;
- вход пользователей;
- оформление заказа с записью в таблицы orders и order_items.
