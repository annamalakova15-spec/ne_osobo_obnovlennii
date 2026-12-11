--
-- PostgreSQL database dump
--

\restrict XJKvLBf9keBBFDfdO8KTs49geQdp4XL5Vt2Z7EDHc7VbsPeCDuDRULPD9LZBhvg

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

-- Started on 2026-12-11 17:00:27

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- TOC entry 4977 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 224 (class 1259 OID 16531)
-- Name: Заказы; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Заказы" (
    id integer NOT NULL,
    "Клиент" integer,
    "Покупка" integer,
    "Цена" numeric,
    "Дата " date,
    "Время" time with time zone,
    "Статус" character varying,
    "Способ оплаты" character varying(20) DEFAULT 'Наличные'::character varying
);


ALTER TABLE public."Заказы" OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16574)
-- Name: Клиент; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Клиент" (
    id integer NOT NULL,
    "Фио" character varying(100) NOT NULL,
    "Телефон" character varying(20) NOT NULL,
    "Адрес" text,
    "Дата регистрации" date DEFAULT CURRENT_DATE,
    "Скидка" numeric(5,2) DEFAULT 0.00,
    "Заметки" text
);


ALTER TABLE public."Клиент" OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16573)
-- Name: Клиент_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Клиент_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Клиент_id_seq" OWNER TO postgres;

--
-- TOC entry 4978 (class 0 OID 0)
-- Dependencies: 225
-- Name: Клиент_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Клиент_id_seq" OWNED BY public."Клиент".id;


--
-- TOC entry 221 (class 1259 OID 16433)
-- Name: Клиенты; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Клиенты" (
    id integer NOT NULL,
    "Фио" character varying(250),
    "Телефон" character varying(20) CONSTRAINT "Клиенты_Номер телефона_not_null" NOT NULL,
    "Адрес" character varying,
    "Номер заказа" integer,
    "Пароль" character varying(100)
);


ALTER TABLE public."Клиенты" OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16432)
-- Name: Клиенты_Номер телефона_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Клиенты_Номер телефона_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Клиенты_Номер телефона_seq" OWNER TO postgres;

--
-- TOC entry 4979 (class 0 OID 0)
-- Dependencies: 220
-- Name: Клиенты_Номер телефона_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Клиенты_Номер телефона_seq" OWNED BY public."Клиенты"."Телефон";


--
-- TOC entry 228 (class 1259 OID 16609)
-- Name: Склад_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Склад_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Склад_id_seq" OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16413)
-- Name: Склад; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Склад" (
    "Кол-во штук" character(100),
    "Цена" numeric,
    "Дата поступления" date,
    id integer DEFAULT nextval('public."Склад_id_seq"'::regclass) NOT NULL,
    "Товар" integer
);


ALTER TABLE public."Склад" OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16606)
-- Name: Товар_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Товар_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Товар_id_seq" OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16451)
-- Name: Товар; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Товар" (
    id integer DEFAULT nextval('public."Товар_id_seq"'::regclass) NOT NULL,
    "Название" character varying,
    "Цвет" character varying,
    "Размер" character varying,
    "Описание" character varying,
    "Дополнение" character varying
);


ALTER TABLE public."Товар" OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16459)
-- Name: Цены; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Цены" (
    id integer NOT NULL,
    "Название товара" character varying NOT NULL,
    "Цена за шт." numeric NOT NULL,
    "Дополнение" character varying,
    "Итог. цена" numeric
);


ALTER TABLE public."Цены" OWNER TO postgres;

--
-- TOC entry 4782 (class 2604 OID 16577)
-- Name: Клиент id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Клиент" ALTER COLUMN id SET DEFAULT nextval('public."Клиент_id_seq"'::regclass);


--
-- TOC entry 4779 (class 2604 OID 16598)
-- Name: Клиенты Телефон; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Клиенты" ALTER COLUMN "Телефон" SET DEFAULT nextval('public."Клиенты_Номер телефона_seq"'::regclass);


--
-- TOC entry 4967 (class 0 OID 16531)
-- Dependencies: 224
-- Data for Name: Заказы; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Заказы" (id, "Клиент", "Покупка", "Цена", "Дата ", "Время", "Статус", "Способ оплаты") FROM stdin;
3	3	1	1500	\N	10:30:00+03	Выполнен	Наличные
4	4	2	2200	\N	11:15:00+03	Активен	Карта
5	5	1	1500	\N	09:00:00+03	Выполнен	Наличные
6	6	2	2200	\N	14:20:00+03	Отменен	Карта
7	7	1	1500	\N	16:45:00+03	Активен	Наличные
8	8	2	2200	\N	12:00:00+03	Выполнен	Наличные
9	9	1	1500	\N	10:10:00+03	Активен	Карта
10	10	2	2200	\N	15:30:00+03	Выполнен	Наличные
11	11	1	1500	\N	11:00:00+03	Отменен	Наличные
12	12	2	2200	\N	13:45:00+03	Активен	Карта
13	13	1	1500	\N	09:30:00+03	Выполнен	Наличные
14	14	2	2200	\N	17:00:00+03	Активен	Наличные
15	15	1	1500	\N	10:20:00+03	Выполнен	Карта
16	16	2	2200	\N	14:00:00+03	Отменен	Наличные
17	17	1	1500	\N	11:30:00+03	Активен	Наличные
18	18	2	2200	\N	16:15:00+03	Выполнен	Карта
19	19	1	1500	\N	10:00:00+03	Активен	Наличные
20	20	2	2200	\N	12:30:00+03	Выполнен	Наличные
21	21	1	1500	\N	09:45:00+03	Отменен	Карта
22	22	2	2200	\N	15:00:00+03	Активен	Наличные
23	23	1	1500	\N	11:20:00+03	Выполнен	Наличные
24	24	2	2200	\N	13:00:00+03	Активен	Карта
25	25	1	1500	\N	10:40:00+03	Выполнен	Наличные
26	26	2	2200	\N	16:30:00+03	Отменен	Наличные
27	27	1	1500	\N	12:15:00+03	Активен	Карта
28	28	2	2200	\N	09:20:00+03	Выполнен	Наличные
29	29	1	1500	\N	14:45:00+03	Активен	Наличные
30	30	2	2200	\N	11:10:00+03	Выполнен	Карта
31	31	1	1500	\N	15:20:00+03	Отменен	Наличные
32	32	2	2200	\N	10:30:00+03	Активен	Наличные
33	33	1	1500	\N	13:40:00+03	Выполнен	Карта
34	34	2	2200	\N	11:50:00+03	Активен	Наличные
35	35	1	1500	\N	16:00:00+03	Выполнен	Наличные
36	36	2	2200	\N	09:15:00+03	Отменен	Карта
37	37	1	1500	\N	14:30:00+03	Активен	Наличные
38	38	2	2200	\N	12:45:00+03	Выполнен	Наличные
39	39	1	1500	\N	10:00:00+03	Активен	Карта
40	40	2	2200	\N	15:15:00+03	Выполнен	Наличные
41	41	1	1500	\N	11:30:00+03	Отменен	Наличные
42	42	2	2200	\N	13:20:00+03	Активен	Карта
43	43	1	1500	\N	09:50:00+03	Выполнен	Наличные
44	44	2	2200	\N	16:40:00+03	Активен	Наличные
45	45	1	1500	\N	12:00:00+03	Выполнен	Карта
46	46	2	2200	\N	10:25:00+03	Отменен	Наличные
47	47	1	1500	\N	14:10:00+03	Активен	Наличные
48	48	2	2200	\N	11:45:00+03	Выполнен	Карта
49	49	1	1500	\N	15:30:00+03	Активен	Наличные
50	50	2	2200	\N	09:00:00+03	Выполнен	Наличные
51	51	1	1500	\N	13:15:00+03	Отменен	Карта
52	52	2	2200	\N	10:50:00+03	Активен	Наличные
\.


--
-- TOC entry 4969 (class 0 OID 16574)
-- Dependencies: 226
-- Data for Name: Клиент; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Клиент" (id, "Фио", "Телефон", "Адрес", "Дата регистрации", "Скидка", "Заметки") FROM stdin;
1	Гуськов Дмитрий Анатольевич	+7 (999) 123-45-67	ул. Цветочная, 5	2026-12-07	10.00	Любит пионы
2	Иванова Мария Сергеевна	+7 (999) 234-56-78	пр. Роз, 12	2026-12-07	5.00	Аллергия на лилии
3	Петров Алексей Иванович	+7 (999) 345-67-89	\N	2026-12-07	0.00	Постоянный клиент
4	Иванов Александр Сергеевич	+7 (900) 100-00-01	ул. Ленина, 1	2026-12-10	0.00	\N
5	Петрова Мария Ивановна	+7 (900) 100-00-02	пр. Мира, 15	2026-12-10	0.00	\N
6	Сидоров Дмитрий Павлович	+7 (900) 100-00-03	ул. Цветочная, 7	2026-12-10	0.00	\N
7	Смирнова Анна Владимировна	+7 (900) 100-00-04	ул. Садовая, 22	2026-12-10	0.00	\N
8	Кузнецов Алексей Николаевич	+7 (900) 100-00-05	бул. Роз, 3	2026-12-10	0.00	\N
9	Попова Екатерина Дмитриевна	+7 (900) 100-00-06	ул. Весенняя, 10	2026-12-10	0.00	\N
10	Васильев Михаил Андреевич	+7 (900) 100-00-07	пр. Парковый, 45	2026-12-10	0.00	\N
11	Соколова Ольга Сергеевна	+7 (900) 100-00-08	ул. Лесная, 8	2026-12-10	0.00	\N
12	Михайлов Артём Игоревич	+7 (900) 100-00-09	ул. Центральная, 12	2026-12-10	0.00	\N
13	Новикова София Александровна	+7 (900) 100-00-10	ул. Мирная, 5	2026-12-10	0.00	\N
14	Фёдоров Иван Петрович	+7 (900) 100-00-11	пр. Южный, 30	2026-12-10	0.00	\N
15	Морозова Виктория Олеговна	+7 (900) 100-00-12	ул. Северная, 18	2026-12-10	0.00	\N
16	Волков Никита Романович	+7 (900) 100-00-13	ул. Восточная, 25	2026-12-10	0.00	\N
17	Алексеева Дарья Михайловна	+7 (900) 100-00-14	ул. Западная, 9	2026-12-10	0.00	\N
18	Лебедев Егор Владиславович	+7 (900) 100-00-15	бул. Победы, 50	2026-12-10	0.00	\N
19	Семенова Алиса Тимофеевна	+7 (900) 100-00-16	ул. Школьная, 4	2026-12-10	0.00	\N
20	Егоров Матвей Денисович	+7 (900) 100-00-17	ул. Молодёжная, 11	2026-12-10	0.00	\N
21	Павлова Варвара Артёмовна	+7 (900) 100-00-18	пр. Космонавтов, 77	2026-12-10	0.00	\N
22	Козлов Кирилл Маркович	+7 (900) 100-00-19	ул. Гагарина, 33	2026-12-10	0.00	\N
23	Степанова Елизавета Львовна	+7 (900) 100-00-20	ул. Пушкина, 14	2026-12-10	0.00	\N
24	Николаев Тимур Эмирович	+7 (900) 100-00-21	ул. Лермонтова, 6	2026-12-10	0.00	\N
25	Орлова Полина Романовна	+7 (900) 100-00-22	пр. Советский, 88	2026-12-10	0.00	\N
26	Андреев Богдан Ярославович	+7 (900) 100-00-23	ул. Кирова, 21	2026-12-10	0.00	\N
27	Макарова Ульяна Даниловна	+7 (900) 100-00-24	ул. Чехова, 16	2026-12-10	0.00	\N
28	Никитин Марк Арсеньевич	+7 (900) 100-00-25	ул. Толстого, 2	2026-12-10	0.00	\N
29	Захарова Ксения Владиславовна	+7 (900) 100-00-26	бул. Цветочный, 40	2026-12-10	0.00	\N
30	Зайцев Платон Тимофеевич	+7 (900) 100-00-27	ул. Берёзовая, 7	2026-12-10	0.00	\N
31	Соловьёва Милана Степановна	+7 (900) 100-00-28	ул. Кленовая, 19	2026-12-10	0.00	\N
32	Борисов Лев Константинович	+7 (900) 100-00-29	пр. Ленинский, 55	2026-12-10	0.00	\N
33	Яковлева Таисия Мироновна	+7 (900) 100-00-30	ул. Октябрьская, 13	2026-12-10	0.00	\N
34	Григорьев Фёдор Георгиевич	+7 (900) 100-00-31	ул. Новая, 28	2026-12-10	0.00	\N
35	Романова Агата Всеволодовна	+7 (900) 100-00-32	ул. Старая, 31	2026-12-10	0.00	\N
36	Воробьёв Савелий Платонович	+7 (900) 100-00-33	пр. Московский, 99	2026-12-10	0.00	\N
37	Сергеева Вероника Эмильевна	+7 (900) 100-00-34	ул. Тверская, 44	2026-12-10	0.00	\N
38	Крылов Даниил Елисеевич	+7 (900) 100-00-35	ул. Арбат, 17	2026-12-10	0.00	\N
39	Максимова Злата Робертовна	+7 (900) 100-00-36	ул. Невский, 62	2026-12-10	0.00	\N
40	Осипов Мирон Тихонович	+7 (900) 100-00-37	пр. Кутузовский, 8	2026-12-10	0.00	\N
41	Белова Стелла Марковна	+7 (900) 100-00-38	ул. Рублёвское, 101	2026-12-10	0.00	\N
42	Комаров Георгий Львович	+7 (900) 100-00-39	ул. Остоженка, 23	2026-12-10	0.00	\N
43	Тарасова Ева Демьяновна	+7 (900) 100-00-40	бул. Тверской, 5	2026-12-10	0.00	\N
44	Жуков Пётр Фёдорович	+7 (900) 100-00-41	ул. Якиманка, 36	2026-12-10	0.00	\N
45	Дмитриева Нина Валерьевна	+7 (900) 100-00-42	пр. Андропова, 72	2026-12-10	0.00	\N
46	Фролов Семён Захарович	+7 (900) 100-00-43	ул. Люблинская, 14	2026-12-10	0.00	\N
47	Абрамова Лариса Геннадьевна	+7 (900) 100-00-44	ул. Вавилова, 48	2026-12-10	0.00	\N
48	Виноградов Илья Данилович	+7 (900) 100-00-45	пр. Вернадского, 90	2026-12-10	0.00	\N
49	Ковалёва Инна Борисовна	+7 (900) 100-00-46	ул. Профсоюзная, 27	2026-12-10	0.00	\N
50	Медведев Глеб Антонович	+7 (900) 100-00-47	ул. Академика, 11	2026-12-10	0.00	\N
51	Антонова Оксана Юрьевна	+7 (900) 100-00-48	бул. Университетский, 66	2026-12-10	0.00	\N
52	Зотов Ярослав Владленович	+7 (900) 100-00-49	ул. Строителей, 39	2026-12-10	0.00	\N
53	Гуськова Диана Эльдаровна	+7 (900) 100-00-50	ул. Финальная, 100	2026-12-10	0.00	\N
\.


--
-- TOC entry 4964 (class 0 OID 16433)
-- Dependencies: 221
-- Data for Name: Клиенты; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Клиенты" (id, "Фио", "Телефон", "Адрес", "Номер заказа", "Пароль") FROM stdin;
4	Петрова Мария Ивановна	+7 (900) 100-00-02	пр. Мира, 15	\N	12345
5	Сидоров Дмитрий Павлович	+7 (900) 100-00-03	ул. Цветочная, 7	\N	12345
6	Смирнова Анна Владимировна	+7 (900) 100-00-04	ул. Садовая, 22	\N	12345
7	Кузнецов Алексей Николаевич	+7 (900) 100-00-05	бул. Роз, 3	\N	12345
8	Попова Екатерина Дмитриевна	+7 (900) 100-00-06	ул. Весенняя, 10	\N	12345
9	Васильев Михаил Андреевич	+7 (900) 100-00-07	пр. Парковый, 45	\N	12345
10	Соколова Ольга Сергеевна	+7 (900) 100-00-08	ул. Лесная, 8	\N	12345
11	Михайлов Артём Игоревич	+7 (900) 100-00-09	ул. Центральная, 12	\N	12345
12	Новикова София Александровна	+7 (900) 100-00-10	ул. Мирная, 5	\N	12345
13	Фёдоров Иван Петрович	+7 (900) 100-00-11	пр. Южный, 30	\N	12345
14	Морозова Виктория Олеговна	+7 (900) 100-00-12	ул. Северная, 18	\N	12345
15	Волков Никита Романович	+7 (900) 100-00-13	ул. Восточная, 25	\N	12345
16	Алексеева Дарья Михайловна	+7 (900) 100-00-14	ул. Западная, 9	\N	12345
17	Лебедев Егор Владиславович	+7 (900) 100-00-15	бул. Победы, 50	\N	12345
18	Семенова Алиса Тимофеевна	+7 (900) 100-00-16	ул. Школьная, 4	\N	12345
19	Егоров Матвей Денисович	+7 (900) 100-00-17	ул. Молодёжная, 11	\N	12345
20	Павлова Варвара Артёмовна	+7 (900) 100-00-18	пр. Космонавтов, 77	\N	12345
21	Козлов Кирилл Маркович	+7 (900) 100-00-19	ул. Гагарина, 33	\N	12345
22	Степанова Елизавета Львовна	+7 (900) 100-00-20	ул. Пушкина, 14	\N	12345
23	Николаев Тимур Эмирович	+7 (900) 100-00-21	ул. Лермонтова, 6	\N	12345
24	Орлова Полина Романовна	+7 (900) 100-00-22	пр. Советский, 88	\N	12345
25	Андреев Богдан Ярославович	+7 (900) 100-00-23	ул. Кирова, 21	\N	12345
26	Макарова Ульяна Даниловна	+7 (900) 100-00-24	ул. Чехова, 16	\N	12345
27	Никитин Марк Арсеньевич	+7 (900) 100-00-25	ул. Толстого, 2	\N	12345
28	Захарова Ксения Владиславовна	+7 (900) 100-00-26	бул. Цветочный, 40	\N	12345
29	Зайцев Платон Тимофеевич	+7 (900) 100-00-27	ул. Берёзовая, 7	\N	12345
30	Соловьёва Милана Степановна	+7 (900) 100-00-28	ул. Кленовая, 19	\N	12345
31	Борисов Лев Константинович	+7 (900) 100-00-29	пр. Ленинский, 55	\N	12345
32	Яковлева Таисия Мироновна	+7 (900) 100-00-30	ул. Октябрьская, 13	\N	12345
33	Григорьев Фёдор Георгиевич	+7 (900) 100-00-31	ул. Новая, 28	\N	12345
34	Романова Агата Всеволодовна	+7 (900) 100-00-32	ул. Старая, 31	\N	12345
35	Воробьёв Савелий Платонович	+7 (900) 100-00-33	пр. Московский, 99	\N	12345
36	Сергеева Вероника Эмильевна	+7 (900) 100-00-34	ул. Тверская, 44	\N	12345
37	Крылов Даниил Елисеевич	+7 (900) 100-00-35	ул. Арбат, 17	\N	12345
38	Максимова Злата Робертовна	+7 (900) 100-00-36	ул. Невский, 62	\N	12345
39	Осипов Мирон Тихонович	+7 (900) 100-00-37	пр. Кутузовский, 8	\N	12345
40	Белова Стелла Марковна	+7 (900) 100-00-38	ул. Рублёвское, 101	\N	12345
41	Комаров Георгий Львович	+7 (900) 100-00-39	ул. Остоженка, 23	\N	12345
42	Тарасова Ева Демьяновна	+7 (900) 100-00-40	бул. Тверской, 5	\N	12345
43	Жуков Пётр Фёдорович	+7 (900) 100-00-41	ул. Якиманка, 36	\N	12345
44	Дмитриева Нина Валерьевна	+7 (900) 100-00-42	пр. Андропова, 72	\N	12345
45	Фролов Семён Захарович	+7 (900) 100-00-43	ул. Люблинская, 14	\N	12345
46	Абрамова Лариса Геннадьевна	+7 (900) 100-00-44	ул. Вавилова, 48	\N	12345
47	Виноградов Илья Данилович	+7 (900) 100-00-45	пр. Вернадского, 90	\N	12345
48	Ковалёва Инна Борисовна	+7 (900) 100-00-46	ул. Профсоюзная, 27	\N	12345
49	Медведев Глеб Антонович	+7 (900) 100-00-47	ул. Академика, 11	\N	12345
50	Антонова Оксана Юрьевна	+7 (900) 100-00-48	бул. Университетский, 66	\N	12345
51	Зотов Ярослав Владленович	+7 (900) 100-00-49	ул. Строителей, 39	\N	12345
52	Гуськова Диана Эльдаровна	+7 (900) 100-00-50	ул. Финальная, 100	\N	12345
3	Иванов Александр Сергеевич	+7 (900) 100-00-01	ул. Ленина, 1	123	12345
\.


--
-- TOC entry 4962 (class 0 OID 16413)
-- Dependencies: 219
-- Data for Name: Склад; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Склад" ("Кол-во штук", "Цена", "Дата поступления", id, "Товар") FROM stdin;
100                                                                                                 	100	\N	7	7
\.


--
-- TOC entry 4965 (class 0 OID 16451)
-- Dependencies: 222
-- Data for Name: Товар; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Товар" (id, "Название", "Цвет", "Размер", "Описание", "Дополнение") FROM stdin;
1	Букет	Розовый	Средний	Букет из нежно-розовых пионов	\N
2	Корзинка роз	Белое	Средний	Корзинка наполненная белыми розами	\N
5	Букеи роз	Белый	Средний	\N	\N
6	Букет роз	Белый	Средний	\N	\N
7	Роза	Белый	Средняя	\N	\N
\.


--
-- TOC entry 4966 (class 0 OID 16459)
-- Dependencies: 223
-- Data for Name: Цены; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Цены" (id, "Название товара", "Цена за шт.", "Дополнение", "Итог. цена") FROM stdin;
\.


--
-- TOC entry 4980 (class 0 OID 0)
-- Dependencies: 225
-- Name: Клиент_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Клиент_id_seq"', 53, true);


--
-- TOC entry 4981 (class 0 OID 0)
-- Dependencies: 220
-- Name: Клиенты_Номер телефона_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Клиенты_Номер телефона_seq"', 1, false);


--
-- TOC entry 4982 (class 0 OID 0)
-- Dependencies: 228
-- Name: Склад_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Склад_id_seq"', 7, true);


--
-- TOC entry 4983 (class 0 OID 0)
-- Dependencies: 227
-- Name: Товар_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Товар_id_seq"', 7, true);


--
-- TOC entry 4802 (class 2606 OID 16538)
-- Name: Заказы Заказы_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Заказы"
    ADD CONSTRAINT "Заказы_pkey" PRIMARY KEY (id);


--
-- TOC entry 4804 (class 2606 OID 16540)
-- Name: Заказы Заказы_Клиент_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Заказы"
    ADD CONSTRAINT "Заказы_Клиент_key" UNIQUE ("Клиент");


--
-- TOC entry 4796 (class 2606 OID 16470)
-- Name: Цены Итоговая цена; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Цены"
    ADD CONSTRAINT "Итоговая цена" UNIQUE ("Итог. цена");


--
-- TOC entry 4806 (class 2606 OID 16586)
-- Name: Клиент Клиент_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Клиент"
    ADD CONSTRAINT "Клиент_pkey" PRIMARY KEY (id);


--
-- TOC entry 4808 (class 2606 OID 16588)
-- Name: Клиент Клиент_Телефон_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Клиент"
    ADD CONSTRAINT "Клиент_Телефон_key" UNIQUE ("Телефон");


--
-- TOC entry 4790 (class 2606 OID 16442)
-- Name: Клиенты Клиенты_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Клиенты"
    ADD CONSTRAINT "Клиенты_pkey" PRIMARY KEY (id);


--
-- TOC entry 4792 (class 2606 OID 16477)
-- Name: Товар Название; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Товар"
    ADD CONSTRAINT "Название" UNIQUE ("Название");


--
-- TOC entry 4786 (class 2606 OID 16520)
-- Name: Склад Склад_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Склад"
    ADD CONSTRAINT "Склад_pkey" PRIMARY KEY (id);


--
-- TOC entry 4788 (class 2606 OID 16559)
-- Name: Склад Склад_Цена_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Склад"
    ADD CONSTRAINT "Склад_Цена_key" UNIQUE ("Цена");


--
-- TOC entry 4794 (class 2606 OID 16458)
-- Name: Товар Товар_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Товар"
    ADD CONSTRAINT "Товар_pkey" PRIMARY KEY (id);


--
-- TOC entry 4798 (class 2606 OID 16468)
-- Name: Цены Цены_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Цены"
    ADD CONSTRAINT "Цены_pkey" PRIMARY KEY (id);


--
-- TOC entry 4800 (class 2606 OID 16566)
-- Name: Цены Цены_Дополнение_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Цены"
    ADD CONSTRAINT "Цены_Дополнение_key" UNIQUE ("Дополнение");


--
-- TOC entry 4814 (class 2606 OID 16589)
-- Name: Заказы fk_client; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Заказы"
    ADD CONSTRAINT fk_client FOREIGN KEY ("Клиент") REFERENCES public."Клиенты"(id) ON DELETE SET NULL;


--
-- TOC entry 4810 (class 2606 OID 16543)
-- Name: Клиенты Клиенты_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Клиенты"
    ADD CONSTRAINT "Клиенты_id_fkey" FOREIGN KEY (id) REFERENCES public."Заказы"("Клиент") NOT VALID;


--
-- TOC entry 4809 (class 2606 OID 16526)
-- Name: Склад Склад_Товар_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Склад"
    ADD CONSTRAINT "Склад_Товар_fkey" FOREIGN KEY ("Товар") REFERENCES public."Товар"(id) NOT VALID;


--
-- TOC entry 4811 (class 2606 OID 16567)
-- Name: Товар Товар_Дополнение_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Товар"
    ADD CONSTRAINT "Товар_Дополнение_fkey" FOREIGN KEY ("Дополнение") REFERENCES public."Цены"("Дополнение") NOT VALID;


--
-- TOC entry 4812 (class 2606 OID 16553)
-- Name: Цены Цены_Название товара_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Цены"
    ADD CONSTRAINT "Цены_Название товара_fkey" FOREIGN KEY ("Название товара") REFERENCES public."Товар"("Название") NOT VALID;


--
-- TOC entry 4813 (class 2606 OID 16560)
-- Name: Цены Цены_Цена за шт._fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Цены"
    ADD CONSTRAINT "Цены_Цена за шт._fkey" FOREIGN KEY ("Цена за шт.") REFERENCES public."Склад"("Цена") NOT VALID;


-- Completed on 2026-12-11 17:00:27

--
-- PostgreSQL database dump complete
--

\unrestrict XJKvLBf9keBBFDfdO8KTs49geQdp4XL5Vt2Z7EDHc7VbsPeCDuDRULPD9LZBhvg

