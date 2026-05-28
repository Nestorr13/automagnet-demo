-- Auto Magnet database schema and seed data
-- SQLite SQL dump generated from index(2).html

PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE car_brands (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL UNIQUE
);
INSERT INTO "car_brands" VALUES(1,'BMW');
INSERT INTO "car_brands" VALUES(2,'Mercedes');
INSERT INTO "car_brands" VALUES(3,'LADA');
CREATE TABLE car_models (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  brand_id INTEGER NOT NULL,
  name TEXT NOT NULL,
  UNIQUE (brand_id, name),
  FOREIGN KEY (brand_id) REFERENCES car_brands(id) ON DELETE CASCADE
);
INSERT INTO "car_models" VALUES(1,1,'1 Series');
INSERT INTO "car_models" VALUES(2,1,'2 Series');
INSERT INTO "car_models" VALUES(3,1,'3 Series');
INSERT INTO "car_models" VALUES(4,1,'4 Series');
INSERT INTO "car_models" VALUES(5,1,'5 Series');
INSERT INTO "car_models" VALUES(6,1,'6 Series');
INSERT INTO "car_models" VALUES(7,1,'7 Series');
INSERT INTO "car_models" VALUES(8,1,'8 Series');
INSERT INTO "car_models" VALUES(9,1,'X1');
INSERT INTO "car_models" VALUES(10,1,'X2');
INSERT INTO "car_models" VALUES(11,1,'X3');
INSERT INTO "car_models" VALUES(12,1,'X4');
INSERT INTO "car_models" VALUES(13,1,'X5');
INSERT INTO "car_models" VALUES(14,1,'X6');
INSERT INTO "car_models" VALUES(15,1,'X7');
INSERT INTO "car_models" VALUES(16,1,'Z4');
INSERT INTO "car_models" VALUES(17,1,'M3');
INSERT INTO "car_models" VALUES(18,1,'M4');
INSERT INTO "car_models" VALUES(19,1,'M5');
INSERT INTO "car_models" VALUES(20,2,'A-Class');
INSERT INTO "car_models" VALUES(21,2,'B-Class');
INSERT INTO "car_models" VALUES(22,2,'C-Class');
INSERT INTO "car_models" VALUES(23,2,'E-Class');
INSERT INTO "car_models" VALUES(24,2,'S-Class');
INSERT INTO "car_models" VALUES(25,2,'CLA');
INSERT INTO "car_models" VALUES(26,2,'CLS');
INSERT INTO "car_models" VALUES(27,2,'GLA');
INSERT INTO "car_models" VALUES(28,2,'GLB');
INSERT INTO "car_models" VALUES(29,2,'GLC');
INSERT INTO "car_models" VALUES(30,2,'GLE');
INSERT INTO "car_models" VALUES(31,2,'GLS');
INSERT INTO "car_models" VALUES(32,2,'G-Class');
INSERT INTO "car_models" VALUES(33,2,'Vito');
INSERT INTO "car_models" VALUES(34,2,'Sprinter');
INSERT INTO "car_models" VALUES(35,3,'Granta');
INSERT INTO "car_models" VALUES(36,3,'Vesta');
INSERT INTO "car_models" VALUES(37,3,'Largus');
INSERT INTO "car_models" VALUES(38,3,'Niva Legend');
INSERT INTO "car_models" VALUES(39,3,'Niva Travel');
INSERT INTO "car_models" VALUES(40,3,'XRAY');
INSERT INTO "car_models" VALUES(41,3,'Priora');
INSERT INTO "car_models" VALUES(42,3,'Kalina');
CREATE TABLE cart_items (
  cart_id INTEGER NOT NULL,
  product_id INTEGER NOT NULL,
  quantity INTEGER NOT NULL DEFAULT 1 CHECK (quantity > 0),
  PRIMARY KEY (cart_id, product_id),
  FOREIGN KEY (cart_id) REFERENCES carts(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);
CREATE TABLE carts (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER,
  status TEXT NOT NULL DEFAULT 'active',
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);
CREATE TABLE categories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL UNIQUE
);
INSERT INTO "categories" VALUES(1,'Тормозная система');
INSERT INTO "categories" VALUES(2,'Фильтры');
INSERT INTO "categories" VALUES(3,'Моторные масла');
INSERT INTO "categories" VALUES(4,'Двигатель');
INSERT INTO "categories" VALUES(5,'Подвеска');
INSERT INTO "categories" VALUES(6,'Электрика');
INSERT INTO "categories" VALUES(7,'Кузов');
INSERT INTO "categories" VALUES(8,'Рулевое управление');
INSERT INTO "categories" VALUES(9,'Охлаждение');
INSERT INTO "categories" VALUES(10,'Трансмиссия');
INSERT INTO "categories" VALUES(11,'Выхлопная система');
INSERT INTO "categories" VALUES(12,'Шины и диски');
INSERT INTO "categories" VALUES(13,'Автохимия');
INSERT INTO "categories" VALUES(14,'Инструменты');
INSERT INTO "categories" VALUES(15,'Аксессуары');
CREATE TABLE order_items (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  order_id INTEGER NOT NULL,
  product_id INTEGER,
  product_name TEXT NOT NULL,
  article TEXT NOT NULL,
  price INTEGER NOT NULL,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL
);
CREATE TABLE orders (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER,
  customer_name TEXT NOT NULL,
  customer_email TEXT NOT NULL,
  customer_phone TEXT,
  delivery_city TEXT,
  delivery_address TEXT,
  status TEXT NOT NULL DEFAULT 'new',
  total_amount INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);
CREATE TABLE product_fitment (
  product_id INTEGER NOT NULL,
  car_model_id INTEGER NOT NULL,
  PRIMARY KEY (product_id, car_model_id),
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
  FOREIGN KEY (car_model_id) REFERENCES car_models(id) ON DELETE CASCADE
);
INSERT INTO "product_fitment" VALUES(1,3);
INSERT INTO "product_fitment" VALUES(1,5);
INSERT INTO "product_fitment" VALUES(1,11);
INSERT INTO "product_fitment" VALUES(1,22);
INSERT INTO "product_fitment" VALUES(1,23);
INSERT INTO "product_fitment" VALUES(1,29);
INSERT INTO "product_fitment" VALUES(1,36);
INSERT INTO "product_fitment" VALUES(1,37);
INSERT INTO "product_fitment" VALUES(1,39);
INSERT INTO "product_fitment" VALUES(2,1);
INSERT INTO "product_fitment" VALUES(2,3);
INSERT INTO "product_fitment" VALUES(2,9);
INSERT INTO "product_fitment" VALUES(2,20);
INSERT INTO "product_fitment" VALUES(2,22);
INSERT INTO "product_fitment" VALUES(2,27);
INSERT INTO "product_fitment" VALUES(2,35);
INSERT INTO "product_fitment" VALUES(2,36);
INSERT INTO "product_fitment" VALUES(2,37);
INSERT INTO "product_fitment" VALUES(2,38);
INSERT INTO "product_fitment" VALUES(2,39);
INSERT INTO "product_fitment" VALUES(2,40);
INSERT INTO "product_fitment" VALUES(2,41);
INSERT INTO "product_fitment" VALUES(2,42);
INSERT INTO "product_fitment" VALUES(3,35);
INSERT INTO "product_fitment" VALUES(3,36);
INSERT INTO "product_fitment" VALUES(3,37);
INSERT INTO "product_fitment" VALUES(3,38);
INSERT INTO "product_fitment" VALUES(3,39);
INSERT INTO "product_fitment" VALUES(3,40);
INSERT INTO "product_fitment" VALUES(3,41);
INSERT INTO "product_fitment" VALUES(3,42);
INSERT INTO "product_fitment" VALUES(4,35);
INSERT INTO "product_fitment" VALUES(4,36);
INSERT INTO "product_fitment" VALUES(4,37);
INSERT INTO "product_fitment" VALUES(4,38);
INSERT INTO "product_fitment" VALUES(4,39);
INSERT INTO "product_fitment" VALUES(4,40);
INSERT INTO "product_fitment" VALUES(4,41);
INSERT INTO "product_fitment" VALUES(4,42);
INSERT INTO "product_fitment" VALUES(5,35);
INSERT INTO "product_fitment" VALUES(5,36);
INSERT INTO "product_fitment" VALUES(5,37);
INSERT INTO "product_fitment" VALUES(5,38);
INSERT INTO "product_fitment" VALUES(5,39);
INSERT INTO "product_fitment" VALUES(5,40);
INSERT INTO "product_fitment" VALUES(5,41);
INSERT INTO "product_fitment" VALUES(5,42);
INSERT INTO "product_fitment" VALUES(6,35);
INSERT INTO "product_fitment" VALUES(6,36);
INSERT INTO "product_fitment" VALUES(6,37);
INSERT INTO "product_fitment" VALUES(6,38);
INSERT INTO "product_fitment" VALUES(6,39);
INSERT INTO "product_fitment" VALUES(6,40);
INSERT INTO "product_fitment" VALUES(6,41);
INSERT INTO "product_fitment" VALUES(6,42);
INSERT INTO "product_fitment" VALUES(7,35);
INSERT INTO "product_fitment" VALUES(7,36);
INSERT INTO "product_fitment" VALUES(7,37);
INSERT INTO "product_fitment" VALUES(7,38);
INSERT INTO "product_fitment" VALUES(7,39);
INSERT INTO "product_fitment" VALUES(7,40);
INSERT INTO "product_fitment" VALUES(7,41);
INSERT INTO "product_fitment" VALUES(7,42);
INSERT INTO "product_fitment" VALUES(8,35);
INSERT INTO "product_fitment" VALUES(8,36);
INSERT INTO "product_fitment" VALUES(8,37);
INSERT INTO "product_fitment" VALUES(8,38);
INSERT INTO "product_fitment" VALUES(8,39);
INSERT INTO "product_fitment" VALUES(8,40);
INSERT INTO "product_fitment" VALUES(8,41);
INSERT INTO "product_fitment" VALUES(8,42);
INSERT INTO "product_fitment" VALUES(9,3);
INSERT INTO "product_fitment" VALUES(9,5);
INSERT INTO "product_fitment" VALUES(9,11);
INSERT INTO "product_fitment" VALUES(9,22);
INSERT INTO "product_fitment" VALUES(9,23);
INSERT INTO "product_fitment" VALUES(9,29);
INSERT INTO "product_fitment" VALUES(9,36);
INSERT INTO "product_fitment" VALUES(9,37);
INSERT INTO "product_fitment" VALUES(9,40);
INSERT INTO "product_fitment" VALUES(10,3);
INSERT INTO "product_fitment" VALUES(10,5);
INSERT INTO "product_fitment" VALUES(10,11);
INSERT INTO "product_fitment" VALUES(10,22);
INSERT INTO "product_fitment" VALUES(10,23);
INSERT INTO "product_fitment" VALUES(10,29);
INSERT INTO "product_fitment" VALUES(10,36);
INSERT INTO "product_fitment" VALUES(10,37);
INSERT INTO "product_fitment" VALUES(10,40);
INSERT INTO "product_fitment" VALUES(11,3);
INSERT INTO "product_fitment" VALUES(11,5);
INSERT INTO "product_fitment" VALUES(11,11);
INSERT INTO "product_fitment" VALUES(11,22);
INSERT INTO "product_fitment" VALUES(11,23);
INSERT INTO "product_fitment" VALUES(11,29);
INSERT INTO "product_fitment" VALUES(11,35);
INSERT INTO "product_fitment" VALUES(11,36);
INSERT INTO "product_fitment" VALUES(11,37);
INSERT INTO "product_fitment" VALUES(12,3);
INSERT INTO "product_fitment" VALUES(12,5);
INSERT INTO "product_fitment" VALUES(12,13);
INSERT INTO "product_fitment" VALUES(12,22);
INSERT INTO "product_fitment" VALUES(12,23);
INSERT INTO "product_fitment" VALUES(12,30);
INSERT INTO "product_fitment" VALUES(12,36);
INSERT INTO "product_fitment" VALUES(12,37);
INSERT INTO "product_fitment" VALUES(12,39);
INSERT INTO "product_fitment" VALUES(13,3);
INSERT INTO "product_fitment" VALUES(13,5);
INSERT INTO "product_fitment" VALUES(13,11);
INSERT INTO "product_fitment" VALUES(13,22);
INSERT INTO "product_fitment" VALUES(13,23);
INSERT INTO "product_fitment" VALUES(13,29);
INSERT INTO "product_fitment" VALUES(13,35);
INSERT INTO "product_fitment" VALUES(13,36);
INSERT INTO "product_fitment" VALUES(13,37);
INSERT INTO "product_fitment" VALUES(13,38);
INSERT INTO "product_fitment" VALUES(13,39);
INSERT INTO "product_fitment" VALUES(13,40);
INSERT INTO "product_fitment" VALUES(13,41);
INSERT INTO "product_fitment" VALUES(13,42);
INSERT INTO "product_fitment" VALUES(14,3);
INSERT INTO "product_fitment" VALUES(14,5);
INSERT INTO "product_fitment" VALUES(14,9);
INSERT INTO "product_fitment" VALUES(14,22);
INSERT INTO "product_fitment" VALUES(14,23);
INSERT INTO "product_fitment" VALUES(14,29);
INSERT INTO "product_fitment" VALUES(14,36);
INSERT INTO "product_fitment" VALUES(14,37);
INSERT INTO "product_fitment" VALUES(14,39);
INSERT INTO "product_fitment" VALUES(15,3);
INSERT INTO "product_fitment" VALUES(15,5);
INSERT INTO "product_fitment" VALUES(15,11);
INSERT INTO "product_fitment" VALUES(15,22);
INSERT INTO "product_fitment" VALUES(15,23);
INSERT INTO "product_fitment" VALUES(15,29);
INSERT INTO "product_fitment" VALUES(15,36);
INSERT INTO "product_fitment" VALUES(15,37);
INSERT INTO "product_fitment" VALUES(15,39);
INSERT INTO "product_fitment" VALUES(16,1);
INSERT INTO "product_fitment" VALUES(16,3);
INSERT INTO "product_fitment" VALUES(16,9);
INSERT INTO "product_fitment" VALUES(16,20);
INSERT INTO "product_fitment" VALUES(16,22);
INSERT INTO "product_fitment" VALUES(16,27);
INSERT INTO "product_fitment" VALUES(16,35);
INSERT INTO "product_fitment" VALUES(16,36);
INSERT INTO "product_fitment" VALUES(16,37);
INSERT INTO "product_fitment" VALUES(16,41);
INSERT INTO "product_fitment" VALUES(16,42);
INSERT INTO "product_fitment" VALUES(17,3);
INSERT INTO "product_fitment" VALUES(17,5);
INSERT INTO "product_fitment" VALUES(17,11);
INSERT INTO "product_fitment" VALUES(17,22);
INSERT INTO "product_fitment" VALUES(17,23);
INSERT INTO "product_fitment" VALUES(17,29);
INSERT INTO "product_fitment" VALUES(17,36);
INSERT INTO "product_fitment" VALUES(17,37);
INSERT INTO "product_fitment" VALUES(17,39);
INSERT INTO "product_fitment" VALUES(18,3);
INSERT INTO "product_fitment" VALUES(18,5);
INSERT INTO "product_fitment" VALUES(18,11);
INSERT INTO "product_fitment" VALUES(18,22);
INSERT INTO "product_fitment" VALUES(18,23);
INSERT INTO "product_fitment" VALUES(18,29);
INSERT INTO "product_fitment" VALUES(18,35);
INSERT INTO "product_fitment" VALUES(18,36);
INSERT INTO "product_fitment" VALUES(18,37);
INSERT INTO "product_fitment" VALUES(18,38);
INSERT INTO "product_fitment" VALUES(18,39);
INSERT INTO "product_fitment" VALUES(18,40);
INSERT INTO "product_fitment" VALUES(18,41);
INSERT INTO "product_fitment" VALUES(18,42);
INSERT INTO "product_fitment" VALUES(19,3);
INSERT INTO "product_fitment" VALUES(19,5);
INSERT INTO "product_fitment" VALUES(19,11);
INSERT INTO "product_fitment" VALUES(19,22);
INSERT INTO "product_fitment" VALUES(19,23);
INSERT INTO "product_fitment" VALUES(19,29);
INSERT INTO "product_fitment" VALUES(19,35);
INSERT INTO "product_fitment" VALUES(19,36);
INSERT INTO "product_fitment" VALUES(19,37);
INSERT INTO "product_fitment" VALUES(19,39);
INSERT INTO "product_fitment" VALUES(20,3);
INSERT INTO "product_fitment" VALUES(20,5);
INSERT INTO "product_fitment" VALUES(20,11);
INSERT INTO "product_fitment" VALUES(20,22);
INSERT INTO "product_fitment" VALUES(20,23);
INSERT INTO "product_fitment" VALUES(20,29);
INSERT INTO "product_fitment" VALUES(20,35);
INSERT INTO "product_fitment" VALUES(20,36);
INSERT INTO "product_fitment" VALUES(20,37);
INSERT INTO "product_fitment" VALUES(20,38);
INSERT INTO "product_fitment" VALUES(20,39);
INSERT INTO "product_fitment" VALUES(21,3);
INSERT INTO "product_fitment" VALUES(21,5);
INSERT INTO "product_fitment" VALUES(21,22);
INSERT INTO "product_fitment" VALUES(21,23);
INSERT INTO "product_fitment" VALUES(21,35);
INSERT INTO "product_fitment" VALUES(21,36);
INSERT INTO "product_fitment" VALUES(21,37);
INSERT INTO "product_fitment" VALUES(22,3);
INSERT INTO "product_fitment" VALUES(22,5);
INSERT INTO "product_fitment" VALUES(22,11);
INSERT INTO "product_fitment" VALUES(22,22);
INSERT INTO "product_fitment" VALUES(22,23);
INSERT INTO "product_fitment" VALUES(22,29);
INSERT INTO "product_fitment" VALUES(22,35);
INSERT INTO "product_fitment" VALUES(22,36);
INSERT INTO "product_fitment" VALUES(22,37);
INSERT INTO "product_fitment" VALUES(23,3);
INSERT INTO "product_fitment" VALUES(23,5);
INSERT INTO "product_fitment" VALUES(23,22);
INSERT INTO "product_fitment" VALUES(23,23);
INSERT INTO "product_fitment" VALUES(23,36);
INSERT INTO "product_fitment" VALUES(23,37);
INSERT INTO "product_fitment" VALUES(23,40);
INSERT INTO "product_fitment" VALUES(24,3);
INSERT INTO "product_fitment" VALUES(24,5);
INSERT INTO "product_fitment" VALUES(24,11);
INSERT INTO "product_fitment" VALUES(24,22);
INSERT INTO "product_fitment" VALUES(24,23);
INSERT INTO "product_fitment" VALUES(24,29);
INSERT INTO "product_fitment" VALUES(24,35);
INSERT INTO "product_fitment" VALUES(24,36);
INSERT INTO "product_fitment" VALUES(24,37);
INSERT INTO "product_fitment" VALUES(24,38);
INSERT INTO "product_fitment" VALUES(24,39);
INSERT INTO "product_fitment" VALUES(24,40);
INSERT INTO "product_fitment" VALUES(24,41);
INSERT INTO "product_fitment" VALUES(24,42);
INSERT INTO "product_fitment" VALUES(25,3);
INSERT INTO "product_fitment" VALUES(25,5);
INSERT INTO "product_fitment" VALUES(25,11);
INSERT INTO "product_fitment" VALUES(25,22);
INSERT INTO "product_fitment" VALUES(25,23);
INSERT INTO "product_fitment" VALUES(25,29);
INSERT INTO "product_fitment" VALUES(25,35);
INSERT INTO "product_fitment" VALUES(25,36);
INSERT INTO "product_fitment" VALUES(25,37);
INSERT INTO "product_fitment" VALUES(25,38);
INSERT INTO "product_fitment" VALUES(25,39);
INSERT INTO "product_fitment" VALUES(25,40);
INSERT INTO "product_fitment" VALUES(25,41);
INSERT INTO "product_fitment" VALUES(25,42);
INSERT INTO "product_fitment" VALUES(26,3);
INSERT INTO "product_fitment" VALUES(26,5);
INSERT INTO "product_fitment" VALUES(26,11);
INSERT INTO "product_fitment" VALUES(26,22);
INSERT INTO "product_fitment" VALUES(26,23);
INSERT INTO "product_fitment" VALUES(26,29);
INSERT INTO "product_fitment" VALUES(26,35);
INSERT INTO "product_fitment" VALUES(26,36);
INSERT INTO "product_fitment" VALUES(26,37);
INSERT INTO "product_fitment" VALUES(26,38);
INSERT INTO "product_fitment" VALUES(26,39);
INSERT INTO "product_fitment" VALUES(26,40);
INSERT INTO "product_fitment" VALUES(26,41);
INSERT INTO "product_fitment" VALUES(26,42);
CREATE TABLE products (
  id INTEGER PRIMARY KEY,
  category_id INTEGER NOT NULL,
  name TEXT NOT NULL,
  article TEXT NOT NULL UNIQUE,
  brand TEXT NOT NULL,
  price INTEGER NOT NULL CHECK (price >= 0),
  popular INTEGER NOT NULL DEFAULT 0,
  tag TEXT,
  icon TEXT,
  image TEXT,
  description TEXT,
  stock_qty INTEGER NOT NULL DEFAULT 10,
  is_active INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id)
);
INSERT INTO "products" VALUES(1,1,'Тормозные колодки Bosch QuietStop','AM-BR-101','Bosch',4290,98,'Хит','brake','images/brakes/bosch-quietstop-bmw-mercedes.png','Комплект передних колодок с низким уровнем шума. Подходит для ежедневной городской езды и устойчив к перегреву.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(2,2,'Масляный фильтр MANN W 712/95','AM-FL-203','MANN',1150,95,'Топ','filter','images/filters/mann-oil-filter-w712-95.png','Фильтр тонкой очистки масла с усиленным корпусом. Помогает продлить срок службы двигателя.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(3,2,'Масляный фильтр HOFER для LADA','AM-FL-HOF-LADA','HOFER',420,94,'LADA','filter','images/filters/hofer-oil-filter.png','Масляный фильтр HOFER для автомобилей LADA. Задерживает загрязнения масла и помогает защищать двигатель при ежедневной эксплуатации.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(4,2,'Масляный фильтр MANN-FILTER для LADA','AM-FL-MANN-LADA','MANN-FILTER',690,96,'Premium','filter','images/filters/mann-oil-filter-w712-95.png','Масляный фильтр MANN-FILTER для всех моделей LADA из подбора. Подходит для плановой замены масла и стабильной защиты двигателя.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(5,3,'Моторное масло Лукойл Genesis 5W-40, 1 л','AM-OIL-540-1','Лукойл',650,97,'1 л','oil','images/oils/lukoil-genesis-5w40-1l.png','Синтетическое моторное масло Лукойл 5W-40 в канистре 1 литр. Подходит для доливки и планового обслуживания всех моделей LADA.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(6,3,'Моторное масло Лукойл Genesis 5W-40, 4 л','AM-OIL-540-4','Лукойл',2450,99,'4 л','oil','images/oils/lukoil-genesis-5w40-4l.png','Канистра 4 литра моторного масла Лукойл 5W-40 для полной замены масла. Совместимо со всеми моделями LADA из каталога.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(7,3,'Моторное масло Лукойл Супер 10W-40, 1 л','AM-OIL-1040-1','Лукойл',520,90,'1 л','oil','images/oils/lukoil-super-10w40-1l.png','Полусинтетическое моторное масло Лукойл 10W-40 в объёме 1 литр. Удобный вариант для доливки в автомобили LADA.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(8,3,'Моторное масло Лукойл Супер 10W-40, 4 л','AM-OIL-1040-4','Лукойл',1950,93,'4 л','oil','images/oils/lukoil-super-10w40-4l.png','Канистра 4 литра моторного масла Лукойл 10W-40 для обслуживания двигателя. Подходит для всех моделей LADA.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(9,3,'Моторное масло NGN Gold 5W-30, 4 л','AM-OIL-NGN-530','NGN',3250,86,'5W-30','oil','images/oils/ngn-gold-5w30-4l.png','Полностью синтетическое моторное масло NGN Gold 5W-30 в канистре 4 литра. API SN/CF, ACEA C3.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(10,3,'Моторное масло Mobil 1 5W-30, 1 л','AM-OIL-MOB-531','Mobil',980,89,'1 л','oil','images/oils/mobil-1-5w30-1l.png','Синтетическое моторное масло Mobil 1 Advanced 5W-30 в объёме 1 литр. ACEA C3, API SN Plus.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(11,4,'Свеча зажигания NGK Iridium IX','AM-EN-312','NGK',1590,89,'Iridium','spark','images/engine/ngk-iridium-ix-spark-plug.png','Иридиевая свеча для стабильного запуска, экономичного расхода топлива и ровной работы двигателя.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(12,5,'Амортизатор Sachs Advantage','AM-SU-420','Sachs',7640,84,'Комфорт','shock','images/suspension/sachs-advantage-shock.png','Газомасляный амортизатор для уверенного управления и комфортного прохождения неровностей.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(13,6,'Аккумулятор Varta Blue Dynamic 60Ah','AM-EL-521','Varta',11900,92,'60Ah','battery','images/electrical/varta-blue-dynamic-d24-60ah.png','Надёжный аккумулятор для легковых автомобилей. Хороший пусковой ток и устойчивость к холодному запуску.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(14,6,'Фара Hella Performance LED','AM-EL-611','Hella',13990,78,'LED','light','images/electrical/hella-performance-led.png','Светодиодная фара с ярким световым пучком, экономичным потреблением и современным внешним видом.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(15,1,'Тормозной диск ATE PowerDisc','AM-BR-211','ATE',5880,88,'Sport','disc','images/brakes/ate-powerdisc.png','Вентилируемый диск с канавкой-индикатором износа. Подходит для стабильного торможения.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(16,4,'Ремень ГРМ Contitech CT1134','AM-EN-808','Contitech',3470,86,'ГРМ','belt','images/engine/contitech-ct1134-timing-belt.png','Прочный ремень газораспределительного механизма с точной геометрией зубьев и стойкостью к износу.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(17,5,'Рычаг подвески Lemförder','AM-SU-909','Lemförder',6420,70,'OEM','arm','images/suspension/lemforder-control-arm.png','Передний рычаг с сайлентблоками. Обеспечивает точность управления и правильную геометрию подвески.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(18,7,'Комплект дворников Valeo Silencio','AM-BD-110','Valeo',2490,76,'2 шт.','wiper','images/body/valeo-silencio-wipers.png','Бескаркасные щётки стеклоочистителя для чистого обзора в дождь и снег, работают тихо и плавно.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(19,8,'Рулевая тяга TRW','AM-ST-TRW-101','TRW',1850,82,'Руль','steering','images/steering/trw-tie-rod.png','Рулевая тяга для восстановления точности управления. Подходит для ремонта рулевого механизма.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(20,9,'Радиатор охлаждения Luzar Classic','AM-CL-LUZ-301','Luzar',6800,81,'Радиатор','cooling','images/cooling/luzar-classic-radiator.png','Радиатор системы охлаждения с алюминиевыми сотами. Подходит для замены при течи или перегреве.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(21,10,'Комплект сцепления Valeo Service','AM-TR-VAL-610','Valeo',16700,79,'Сцепление','gearbox','images/transmission/valeo-clutch-kit.png','Комплект сцепления для плавного трогания и переключения передач.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(22,11,'Глушитель задний Bosal Standard','AM-EX-BOS-801','Bosal',7800,66,'Глушитель','exhaust','images/exhaust/bosal-standard-muffler.png','Задний глушитель для снижения шума выхлопа и восстановления герметичности системы.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(23,12,'Диск колёсный Magnet R16 Silver','AM-WH-R16-458','Magnet Wheels',6200,84,'R16','wheel','images/wheels/magnet-r16-silver.png','Литой диск Magnet Wheels R16 в серебристом исполнении. Пятилучевая спицевая конструкция, 5 отверстий под крепёж.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(24,13,'Очиститель тормозов CleanBrake, 650 мл','AM-CH-CB-650','CleanBrake',450,86,'650 мл','chemistry','images/chemistry/cleanbrake-650ml.png','Универсальная автохимия для обслуживания тормозных механизмов и деталей подвески.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(25,14,'Набор головок ToolBox 46 предметов','AM-TL-TB-046','ToolBox',2850,90,'46 шт.','tool','images/tools/toolbox-46-piece-set.png','Набор инструмента для базового ремонта и обслуживания автомобиля в гараже.',10,1,'2026-05-28 20:26:51');
INSERT INTO "products" VALUES(26,15,'Компрессор автомобильный AirPump 12V','AM-AC-AP-12V','AirPump',2600,87,'12V','accessory','images/accessories/airpump-12v.png','Автомобильный компрессор для подкачки шин от розетки 12V.',10,1,'2026-05-28 20:26:51');
CREATE TABLE users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  role TEXT NOT NULL DEFAULT 'customer',
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO "users" VALUES(1,'Администратор','admin@automagnet.example','240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9','admin','2026-05-28 20:26:51');
INSERT INTO "users" VALUES(2,'Тестовый клиент','client@automagnet.example','186474c1f2c2f735a54c2cf82ee8e87f2a5cd30940e280029363fecedfc5328c','customer','2026-05-28 20:26:51');
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_search ON products(name, article, brand);
CREATE INDEX idx_fitment_product ON product_fitment(product_id);
CREATE INDEX idx_fitment_model ON product_fitment(car_model_id);
DELETE FROM "sqlite_sequence";
INSERT INTO "sqlite_sequence" VALUES('categories',15);
INSERT INTO "sqlite_sequence" VALUES('car_brands',3);
INSERT INTO "sqlite_sequence" VALUES('car_models',42);
INSERT INTO "sqlite_sequence" VALUES('users',2);
COMMIT;
