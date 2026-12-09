--
-- PostgreSQL database dump
--

\restrict ml6rvPrjtpO9lL7yXr4deINW7Bw1sGDOUuyvl5D2e5pfpOrx2FwHfZZWFp4o6o4

-- Dumped from database version 18.6 (Postgres.app)
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-02 13:40:13 CET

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 33097)
-- Name: authors; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.authors (
    author_id integer NOT NULL,
    firstname character varying(50) CONSTRAINT authors_firsname_not_null NOT NULL,
    lastname character varying(50) NOT NULL
);


ALTER TABLE public.authors OWNER TO fantasylover;

--
-- TOC entry 219 (class 1259 OID 33096)
-- Name: authors_author_id_seq; Type: SEQUENCE; Schema: public; Owner: fantasylover
--

ALTER TABLE public.authors ALTER COLUMN author_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.authors_author_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 236 (class 1259 OID 33222)
-- Name: book_categories; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.book_categories (
    book_category_id integer NOT NULL,
    book_fk integer NOT NULL,
    category_fk integer
);


ALTER TABLE public.book_categories OWNER TO fantasylover;

--
-- TOC entry 235 (class 1259 OID 33221)
-- Name: book_categories_book_category_id_seq; Type: SEQUENCE; Schema: public; Owner: fantasylover
--

ALTER TABLE public.book_categories ALTER COLUMN book_category_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.book_categories_book_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 222 (class 1259 OID 33106)
-- Name: books; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.books (
    book_id integer NOT NULL,
    title character varying(100) NOT NULL,
    description text NOT NULL,
    series character varying(100),
    publisher character varying(50) NOT NULL,
    page_count integer NOT NULL,
    audio_length interval(0),
    language character varying(50) NOT NULL,
    image character varying(500),
    author_fk integer
);


ALTER TABLE public.books OWNER TO fantasylover;

--
-- TOC entry 221 (class 1259 OID 33105)
-- Name: books_book_id_seq; Type: SEQUENCE; Schema: public; Owner: fantasylover
--

ALTER TABLE public.books ALTER COLUMN book_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.books_book_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 224 (class 1259 OID 33125)
-- Name: categories; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.categories (
    category_id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.categories OWNER TO fantasylover;

--
-- TOC entry 223 (class 1259 OID 33124)
-- Name: categories_category_id_seq; Type: SEQUENCE; Schema: public; Owner: fantasylover
--

ALTER TABLE public.categories ALTER COLUMN category_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.categories_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 228 (class 1259 OID 33148)
-- Name: ratings; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.ratings (
    rating_id integer NOT NULL,
    rating integer NOT NULL
);


ALTER TABLE public.ratings OWNER TO fantasylover;

--
-- TOC entry 227 (class 1259 OID 33147)
-- Name: ratings_rating_id_seq; Type: SEQUENCE; Schema: public; Owner: fantasylover
--

ALTER TABLE public.ratings ALTER COLUMN rating_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.ratings_rating_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 230 (class 1259 OID 33156)
-- Name: reviews; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.reviews (
    review_id integer NOT NULL,
    description character varying(500),
    date_created date CONSTRAINT reviews_date_crated_not_null NOT NULL,
    user_fk integer NOT NULL,
    rating_fk integer NOT NULL,
    book_fk integer NOT NULL
);


ALTER TABLE public.reviews OWNER TO fantasylover;

--
-- TOC entry 229 (class 1259 OID 33155)
-- Name: reviews_review_id_seq; Type: SEQUENCE; Schema: public; Owner: fantasylover
--

ALTER TABLE public.reviews ALTER COLUMN review_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.reviews_review_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 232 (class 1259 OID 33184)
-- Name: user_favorites; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.user_favorites (
    user_favorite_id integer NOT NULL,
    user_fk integer NOT NULL,
    book_fk integer
);


ALTER TABLE public.user_favorites OWNER TO fantasylover;

--
-- TOC entry 231 (class 1259 OID 33183)
-- Name: user_favorites_user_favorite_id_seq; Type: SEQUENCE; Schema: public; Owner: fantasylover
--

ALTER TABLE public.user_favorites ALTER COLUMN user_favorite_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.user_favorites_user_favorite_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 226 (class 1259 OID 33133)
-- Name: users; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(50) NOT NULL,
    firstname character varying(50) NOT NULL,
    lastname character varying(50) NOT NULL,
    currently_reading_fk integer
);


ALTER TABLE public.users OWNER TO fantasylover;

--
-- TOC entry 234 (class 1259 OID 33202)
-- Name: users_read; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.users_read (
    user_read_id integer NOT NULL,
    user_fk integer NOT NULL,
    book_fk integer NOT NULL,
    finish_date date NOT NULL
);


ALTER TABLE public.users_read OWNER TO fantasylover;

--
-- TOC entry 233 (class 1259 OID 33201)
-- Name: users_read_user_read_id_seq; Type: SEQUENCE; Schema: public; Owner: fantasylover
--

ALTER TABLE public.users_read ALTER COLUMN user_read_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_read_user_read_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 33132)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: fantasylover
--

ALTER TABLE public.users ALTER COLUMN user_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 3889 (class 0 OID 33097)
-- Dependencies: 220
-- Data for Name: authors; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (1, 'J.R.R.', 'Tolkien');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (2, 'George R.R.', 'Martin');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (3, 'Brandon', 'Sanderson');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (4, 'Patrick', 'Rothfuss');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (5, 'Ursula K.', 'Le Guin');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (6, 'Terry', 'Pratchett');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (7, 'Robin', 'Hobb');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (8, 'N.K.', 'Jemisin');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (9, 'Joe', 'Abercrombie');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (10, 'Neil', 'Gaiman');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (11, 'Robert', 'Jordan');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (12, 'C.S.', 'Lewis');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (13, 'J.K.', 'Rowling');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (14, 'Andrzej', 'Sapkowski');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (15, 'Raymond E.', 'Feist');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (16, 'Terry', 'Brooks');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (17, 'David', 'Eddings');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (18, 'Anne', 'McCaffrey');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (19, 'Tad', 'Williams');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (20, 'Guy Gavriel', 'Kay');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (21, 'Steven', 'Erikson');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (22, 'Scott', 'Lynch');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (23, 'R.F.', 'Kuang');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (24, 'Sarah J.', 'Maas');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (25, 'Leigh', 'Bardugo');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (26, 'Naomi', 'Novik');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (27, 'Diana Wynne', 'Jones');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (28, 'Lloyd', 'Alexander');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (29, 'Philip', 'Pullman');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (30, 'Michael', 'Moorcock');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (31, 'Fritz', 'Leiber');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (32, 'Robert E.', 'Howard');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (33, 'Mercedes', 'Lackey');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (34, 'Jim', 'Butcher');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (35, 'Christopher', 'Paolini');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (36, 'Rick', 'Riordan');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (37, 'Susanna', 'Clarke');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (38, 'Katherine', 'Arden');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (39, 'V.E.', 'Schwab');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (40, 'Madeline', 'Miller');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (41, 'Tamora', 'Pierce');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (42, 'Garth', 'Nix');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (43, 'Trudi', 'Canavan');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (44, 'Melanie', 'Rawn');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (45, 'Jacqueline', 'Carey');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (46, 'Glen', 'Cook');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (47, 'Mark', 'Lawrence');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (48, 'Peter V.', 'Brett');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (49, 'Samantha', 'Shannon');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (50, 'Marion Zimmer', 'Bradley');


--
-- TOC entry 3905 (class 0 OID 33222)
-- Dependencies: 236
-- Data for Name: book_categories; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (1, 1, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (2, 1, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (3, 1, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (4, 2, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (5, 2, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (6, 2, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (7, 3, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (8, 3, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (9, 3, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (10, 4, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (11, 4, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (12, 4, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (13, 5, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (14, 5, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (15, 5, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (16, 6, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (17, 6, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (18, 6, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (19, 7, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (20, 7, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (21, 7, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (22, 8, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (23, 8, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (24, 8, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (25, 9, 12);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (26, 9, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (27, 9, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (28, 10, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (29, 10, 20);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (30, 10, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (31, 11, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (32, 11, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (33, 11, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (34, 12, 29);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (35, 12, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (36, 12, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (37, 13, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (38, 13, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (39, 13, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (40, 14, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (41, 14, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (42, 14, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (43, 15, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (44, 15, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (45, 15, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (46, 16, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (47, 16, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (48, 16, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (49, 17, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (50, 17, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (51, 17, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (52, 18, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (53, 18, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (54, 18, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (55, 19, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (56, 19, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (57, 19, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (58, 20, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (59, 20, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (60, 20, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (61, 21, 12);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (62, 21, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (63, 21, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (64, 22, 26);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (65, 22, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (66, 22, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (67, 23, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (68, 23, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (69, 23, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (70, 24, 11);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (71, 24, 13);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (72, 24, 3);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (73, 24, 2);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (74, 25, 11);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (75, 25, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (76, 25, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (77, 26, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (78, 26, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (79, 26, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (80, 27, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (81, 27, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (82, 27, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (83, 28, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (84, 28, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (85, 28, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (86, 29, 29);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (87, 29, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (88, 29, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (89, 30, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (90, 30, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (91, 30, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (92, 31, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (93, 31, 22);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (94, 31, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (95, 32, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (96, 32, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (97, 32, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (98, 33, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (99, 33, 21);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (100, 33, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (101, 34, 20);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (102, 34, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (103, 34, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (104, 35, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (105, 35, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (106, 35, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (107, 36, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (108, 36, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (109, 36, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (110, 37, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (111, 37, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (112, 37, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (113, 38, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (114, 38, 13);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (115, 38, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (116, 39, 29);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (117, 39, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (118, 39, 26);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (119, 40, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (120, 40, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (121, 40, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (122, 41, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (123, 41, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (124, 41, 22);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (125, 42, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (126, 42, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (127, 42, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (128, 43, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (129, 43, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (130, 43, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (131, 44, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (132, 44, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (133, 44, 21);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (134, 45, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (135, 45, 3);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (136, 45, 21);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (137, 46, 12);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (138, 46, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (139, 46, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (140, 47, 12);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (141, 47, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (142, 47, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (143, 48, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (144, 48, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (145, 48, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (146, 49, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (147, 49, 11);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (148, 49, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (149, 50, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (150, 50, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (151, 50, 27);


--
-- TOC entry 3891 (class 0 OID 33106)
-- Dependencies: 222
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (1, 'The Hobbit', 'A reluctant hobbit joins a company of dwarves to reclaim their mountain home from a dragon.', 'Middle-earth', 'HarperCollins', 310, '11:08:00', 'English', NULL, 1);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (2, 'A Game of Thrones', 'Noble houses fight for the Iron Throne while an ancient threat gathers in the north.', 'A Song of Ice and Fire', 'Bantam Books', 694, '33:46:00', 'English', NULL, 2);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (3, 'The Way of Kings', 'A slave, a scholar and a soldier are drawn into a war on a world scoured by great storms.', 'The Stormlight Archive', 'Tor Books', 1007, '45:30:00', 'English', NULL, 3);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (4, 'The Name of the Wind', 'A legendary wizard tells the story of how he grew from street orphan to arcane university student.', 'The Kingkiller Chronicle', 'DAW Books', 662, '27:55:00', 'English', NULL, 4);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (5, 'A Wizard of Earthsea', 'A proud young mage releases a shadow into the world and must hunt it across the sea.', 'Earthsea', 'Parnassus Press', 183, '06:30:00', 'English', NULL, 5);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (6, 'Guards! Guards!', 'The Ankh-Morpork City Watch faces a secret society that has summoned a dragon.', 'Discworld', 'Gollancz', 416, '10:30:00', 'English', NULL, 6);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (7, 'Assassin''s Apprentice', 'A royal bastard is trained as a secret assassin while learning a forbidden magic.', 'Farseer Trilogy', 'Bantam Spectra', 435, '15:50:00', 'English', NULL, 7);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (8, 'The Fifth Season', 'In a land of constant catastrophe, a woman searches for her kidnapped daughter.', 'The Broken Earth', 'Orbit', 468, '15:00:00', 'English', NULL, 8);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (9, 'The Blade Itself', 'A torturer, a barbarian and a vain nobleman are pulled into the schemes of a powerful wizard.', 'The First Law', 'Gollancz', 515, '19:45:00', 'English', NULL, 9);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (10, 'American Gods', 'An ex-convict becomes the bodyguard of a conman who is gathering old gods for a coming war.', NULL, 'William Morrow', 465, '18:40:00', 'English', NULL, 10);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (11, 'The Eye of the World', 'Three village boys are led away from home as the Dark One stirs again.', 'The Wheel of Time', 'Tor Books', 782, '29:40:00', 'English', NULL, 11);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (12, 'The Lion, the Witch and the Wardrobe', 'Four siblings step through a wardrobe into a frozen land ruled by a White Witch.', 'The Chronicles of Narnia', 'Geoffrey Bles', 208, '05:20:00', 'English', NULL, 12);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (13, 'Harry Potter and the Philosopher''s Stone', 'An orphan learns he is a wizard and starts his first year at a school of magic.', 'Harry Potter', 'Bloomsbury', 223, '08:30:00', 'English', NULL, 13);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (14, 'The Last Wish', 'A monster hunter takes on strange contracts in a world where destiny is hard to escape.', 'The Witcher', 'Gollancz', 288, '09:50:00', 'English', NULL, 14);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (15, 'Magician', 'A kitchen boy and his friend are caught up in a war between two worlds.', 'The Riftwar Saga', 'Doubleday', 681, '25:00:00', 'English', NULL, 15);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (16, 'The Sword of Shannara', 'A half-elf is sent to find a magic sword capable of defeating a dark lord.', 'Shannara', 'Del Rey', 726, NULL, 'English', NULL, 16);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (17, 'Pawn of Prophecy', 'A farm boy is swept into a quest to recover a stolen orb with a mysterious guardian.', 'The Belgariad', 'Del Rey', 301, '09:40:00', 'English', NULL, 17);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (18, 'Dragonflight', 'A young woman bonds with a dragon queen and fights to save a world threatened by falling spores.', 'Dragonriders of Pern', 'Ballantine Books', 311, '09:30:00', 'English', NULL, 18);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (19, 'The Dragonbone Chair', 'A kitchen boy at a royal castle is drawn into a conflict over the throne and an ancient evil.', 'Memory, Sorrow, and Thorn', 'DAW Books', 766, '29:00:00', 'English', NULL, 19);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (20, 'Tigana', 'A group of rebels tries to restore a land whose very name has been erased by magic.', NULL, 'Penguin Canada', 676, '25:30:00', 'English', NULL, 20);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (21, 'Gardens of the Moon', 'Imperial soldiers and mages struggle over the conquest of a free city.', 'Malazan Book of the Fallen', 'Bantam UK', 666, '23:45:00', 'English', NULL, 21);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (22, 'The Lies of Locke Lamora', 'A charming thief and his crew run elaborate cons in a canal city.', 'Gentleman Bastard', 'Gollancz', 499, '22:10:00', 'English', NULL, 22);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (23, 'The Poppy War', 'An orphan wins a place at an elite military school and discovers a dangerous power.', 'The Poppy War', 'Harper Voyager', 544, '20:55:00', 'English', NULL, 23);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (24, 'A Court of Thorns and Roses', 'A huntress is taken to a faerie land after killing a wolf in the woods.', 'A Court of Thorns and Roses', 'Bloomsbury', 419, '16:00:00', 'English', NULL, 24);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (25, 'Shadow and Bone', 'A lowly soldier discovers she can summon light, and is taken in by an elite order of magic users.', 'Grisha Trilogy', 'Henry Holt', 358, '09:50:00', 'English', NULL, 25);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (26, 'Uprooted', 'A village girl is chosen by a wizard and drawn into a battle against a sinister forest.', NULL, 'Del Rey', 438, '17:30:00', 'English', NULL, 26);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (27, 'Howl''s Moving Castle', 'A hat-maker cursed with old age finds shelter in a wizard''s walking castle.', 'Howl''s Moving Castle', 'Greenwillow Books', 329, '08:20:00', 'English', NULL, 27);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (28, 'The Book of Three', 'An assistant pig-keeper takes up arms against the Horned King.', 'The Chronicles of Prydain', 'Henry Holt', 217, '05:30:00', 'English', NULL, 28);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (29, 'Northern Lights', 'A girl sets out for the Arctic to rescue kidnapped children and uncovers a plot involving parallel worlds.', 'His Dark Materials', 'Scholastic UK', 399, '10:30:00', 'English', NULL, 29);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (30, 'Elric of Melniboné', 'A sickly emperor wields a soul-drinking sword while his empire decays.', 'Elric', 'Hutchinson', 191, '06:00:00', 'English', NULL, 30);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (31, 'Swords and Deviltry', 'A barbarian and a thief meet and form a lasting friendship in a city of rogues.', 'Fafhrd and the Gray Mouser', 'Ace Books', 192, NULL, 'English', NULL, 31);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (32, 'The Coming of Conan the Cimmerian', 'A collection of tales following a mighty barbarian on his rise to power.', 'Conan the Barbarian', 'Del Rey', 419, NULL, 'English', NULL, 32);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (33, 'Magic''s Pawn', 'A troubled young man finds his magical gift and a mentor who changes his life.', 'The Last Herald-Mage', 'DAW Books', 320, NULL, 'English', NULL, 33);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (34, 'Storm Front', 'A wizard for hire in modern Chicago investigates a magical double murder.', 'The Dresden Files', 'Roc', 322, '08:00:00', 'English', NULL, 34);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (35, 'Eragon', 'A farm boy finds a dragon egg and becomes a Dragon Rider against a tyrant king.', 'The Inheritance Cycle', 'Knopf', 509, '17:10:00', 'English', NULL, 35);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (36, 'The Lightning Thief', 'A boy learns he is the son of a Greek god and sets out to stop a war among the gods.', 'Percy Jackson and the Olympians', 'Disney Hyperion', 377, '10:00:00', 'English', NULL, 36);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (37, 'Jonathan Strange & Mr Norrell', 'Two magicians bring English magic back during the Napoleonic Wars, and fall out.', NULL, 'Bloomsbury', 782, '32:00:00', 'English', NULL, 37);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (38, 'The Bear and the Nightingale', 'A girl in medieval Russia must defend her village from ancient spirits.', 'Winternight Trilogy', 'Del Rey', 322, '12:30:00', 'English', NULL, 38);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (39, 'A Darker Shade of Magic', 'A traveller between parallel Londons gets caught in a dangerous artifact smuggling plot.', 'Shades of Magic', 'Tor Books', 400, '13:00:00', 'English', NULL, 39);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (40, 'Circe', 'The daughter of a Titan is exiled to an island where she hones her magic.', NULL, 'Little, Brown and Company', 393, '12:00:00', 'English', NULL, 40);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (41, 'Alanna: The First Adventure', 'A girl disguises herself as a boy to train as a knight.', 'Song of the Lioness', 'Atheneum Books', 241, '06:30:00', 'English', NULL, 41);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (42, 'Sabriel', 'A young necromancer travels into the land of the dead to find her missing father.', 'Old Kingdom', 'HarperCollins', 292, '08:50:00', 'English', NULL, 42);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (43, 'The Magicians'' Guild', 'A girl with untrained magic is taken in by the guild of magicians.', 'The Black Magician Trilogy', 'Voyager', 412, '14:20:00', 'English', NULL, 43);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (44, 'Dragon Prince', 'A prince marked by dragons and a young sorceress are drawn together by war and prophecy.', 'Dragon Prince', 'DAW Books', 475, NULL, 'English', NULL, 44);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (45, 'Kushiel''s Dart', 'A courtesan trained as a spy uncovers a plot to take the throne.', 'Phèdre''s Trilogy', 'Tor Books', 701, '33:00:00', 'English', NULL, 45);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (46, 'The Black Company', 'A band of mercenaries serves a sorceress empress in a grim war.', 'The Black Company', 'Tor Books', 319, '09:30:00', 'English', NULL, 46);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (47, 'Prince of Thorns', 'A young prince turned ruthless warlord fights to reclaim his father''s throne.', 'The Broken Empire', 'Voyager', 296, '08:00:00', 'English', NULL, 47);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (48, 'The Warded Man', 'Three survivors fight back against demons that rise from the ground each night.', 'Demon Cycle', 'Del Rey', 544, '18:30:00', 'English', NULL, 48);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (49, 'The Priory of the Orange Tree', 'Queens, dragons and secret orders face an ancient threat returning to the world.', NULL, 'Bloomsbury', 848, '28:00:00', 'English', NULL, 49);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (50, 'The Mists of Avalon', 'The Arthurian legend retold through the women who shaped it.', 'Avalon', 'Alfred A. Knopf', 876, '49:15:00', 'English', NULL, 50);


--
-- TOC entry 3893 (class 0 OID 33125)
-- Dependencies: 224
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (1, 'Adventure');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (2, 'Enemies to Lovers');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (3, 'Smut');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (4, 'Slow Burn');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (5, 'Found Family');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (6, 'Chosen One');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (7, 'Dragons');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (8, 'Magic School');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (9, 'Epic Fantasy');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (10, 'Dark Fantasy');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (11, 'Romantasy');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (12, 'Grimdark');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (13, 'Fae');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (14, 'Quest');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (15, 'Coming of Age');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (16, 'Political Intrigue');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (17, 'War');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (18, 'Mythology');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (19, 'Fairy Tale Retelling');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (20, 'Urban Fantasy');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (21, 'Forbidden Love');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (22, 'Friends to Lovers');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (23, 'Morally Grey Characters');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (24, 'Mystery');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (25, 'Humor');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (26, 'Heist');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (27, 'Witches');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (28, 'Vampires');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (29, 'Portal Fantasy');
INSERT INTO public.categories OVERRIDING SYSTEM VALUE VALUES (30, 'Sword and Sorcery');


--
-- TOC entry 3897 (class 0 OID 33148)
-- Dependencies: 228
-- Data for Name: ratings; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (1, 1);
INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (2, 2);
INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (3, 3);
INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (4, 4);
INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (5, 5);


--
-- TOC entry 3899 (class 0 OID 33156)
-- Dependencies: 230
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (1, 'A cozy classic. Bilbo is such a lovable hero.', '2026-01-12', 9, 5, 1);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (2, 'Brutal, gripping and impossible to put down.', '2026-01-18', 6, 5, 2);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (3, 'The worldbuilding is incredible, but it is a long read.', '2026-01-25', 3, 4, 3);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (4, 'Beautiful prose. I just wish the sequel would come out.', '2026-02-02', 11, 5, 4);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (5, 'Short but deep. It has stayed with me for weeks.', '2026-02-09', 15, 4, 5);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (6, 'Hilarious and clever. The Watch is my favorite part of Discworld.', '2026-02-14', 11, 5, 6);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (7, 'Slow start, but the ending broke my heart.', '2026-02-20', 4, 4, 7);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (8, 'Original magic system and a very strong main character.', '2026-02-27', 17, 5, 8);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (9, 'Dark humor and great fight scenes.', '2026-03-05', 6, 4, 9);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (10, 'Weird and wonderful, but not for everyone.', '2026-03-11', 8, 3, 10);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (11, 'A great start to a huge series.', '2026-03-17', 4, 4, 11);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (12, 'Nostalgic. I read this as a kid and it still works.', '2026-03-24', 20, 5, 12);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (13, 'Magical from start to finish.', '2026-03-30', 7, 5, 13);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (14, 'Fun short stories with a very likeable Geralt.', '2026-04-06', 14, 4, 14);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (15, 'Classic epic fantasy, a bit old-fashioned.', '2026-04-12', 16, 3, 15);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (16, NULL, '2026-04-19', 13, 3, 16);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (17, 'Comfort reading at its best.', '2026-04-25', 12, 4, 17);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (18, 'I loved the dragons, less so the pacing.', '2026-05-03', 1, 4, 18);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (19, 'Slow, but the payoff is worth it.', '2026-05-10', 15, 4, 19);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (20, 'A haunting story about identity and loss.', '2026-05-16', 18, 5, 20);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (21, 'Too many characters for me to keep track of.', '2026-05-23', 16, 2, 21);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (22, 'Clever heists and great banter between the crew.', '2026-05-30', 4, 5, 22);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (23, 'Dark, intense and unforgettable.', '2026-06-07', 3, 5, 23);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (24, 'Spicy, addictive and I could not stop reading.', '2026-06-13', 2, 5, 24);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (25, 'Fun idea but the characters felt a bit flat.', '2026-06-20', 5, 3, 25);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (26, 'Like a fairy tale you do not want to end.', '2026-06-27', 10, 5, 26);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (27, 'Charming and funny, a great comfort read.', '2026-07-04', 12, 5, 27);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (28, NULL, '2026-07-11', 17, 4, 28);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (29, 'Not what I expected, but I am glad I read it.', '2026-07-18', 14, 3, 29);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (30, 'A feast for fans of Greek myth. Circe is wonderful.', '2026-07-25', 18, 5, 40);


--
-- TOC entry 3901 (class 0 OID 33184)
-- Dependencies: 232
-- Data for Name: user_favorites; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (1, 1, 35);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (2, 1, 49);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (3, 2, 26);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (4, 2, 38);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (5, 3, 4);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (6, 3, 8);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (7, 4, 31);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (8, 4, 30);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (9, 5, 38);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (10, 5, 45);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (11, 6, 46);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (12, 6, 47);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (13, 7, 27);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (14, 7, 42);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (15, 8, 40);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (16, 8, 37);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (17, 9, 12);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (18, 9, 50);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (19, 10, 24);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (20, 10, 45);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (21, 11, 14);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (22, 11, 15);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (23, 12, 13);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (24, 12, 41);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (25, 13, 33);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (26, 13, 34);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (27, 14, 5);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (28, 14, 43);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (29, 15, 20);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (30, 15, 37);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (31, 16, 48);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (32, 16, 3);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (33, 17, 4);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (34, 17, 23);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (35, 18, 36);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (36, 18, 50);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (37, 19, 26);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (38, 19, 39);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (39, 20, 12);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (40, 20, 13);


--
-- TOC entry 3895 (class 0 OID 33133)
-- Dependencies: 226
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (1, 'dragonrider92', 'Emma', 'Hansen', 1);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (2, 'bookwormlise', 'Lise', 'Nielsen', 24);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (3, 'moonlitreader', 'Sofie', 'Andersen', 3);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (4, 'swordandsorcery', 'Magnus', 'Larsen', 11);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (5, 'fae_queen', 'Ida', 'Pedersen', 24);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (6, 'grimdarkgreg', 'Gregers', 'Jensen', 9);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (7, 'wizardofwords', 'Oliver', 'Kristiansen', 13);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (8, 'shelfgoblin', 'Nora', 'Berg', NULL);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (9, 'hobbitfan', 'Jonas', 'Olsen', 1);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (10, 'romantasy_rose', 'Rosa', 'Christensen', 38);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (11, 'questforcoffee', 'Anders', 'Sørensen', 6);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (12, 'pagesandpotions', 'Freja', 'Rasmussen', 27);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (13, 'dungeondave', 'David', 'Mortensen', NULL);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (14, 'ravenclawreader', 'Maja', 'Eriksen', 13);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (15, 'elvenlibrarian', 'Thea', 'Johansen', 5);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (16, 'orcsandtea', 'Henrik', 'Lund', 21);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (17, 'storm_light', 'Karl', 'Dahl', 3);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (18, 'mythmaker', 'Astrid', 'Møller', 40);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (19, 'nightingalenina', 'Nina', 'Holm', 38);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (20, 'lostinnarnia', 'Mads', 'Kjær', NULL);


--
-- TOC entry 3903 (class 0 OID 33202)
-- Dependencies: 234
-- Data for Name: users_read; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (1, 9, 1, '2026-01-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (2, 6, 2, '2026-01-16');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (3, 3, 3, '2026-01-22');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (4, 11, 4, '2026-01-30');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (5, 15, 5, '2026-02-07');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (6, 11, 6, '2026-02-12');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (7, 4, 7, '2026-02-18');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (8, 17, 8, '2026-02-25');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (9, 6, 9, '2026-03-03');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (10, 8, 10, '2026-03-09');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (11, 4, 11, '2026-03-15');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (12, 20, 12, '2026-03-22');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (13, 7, 13, '2026-03-28');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (14, 14, 14, '2026-04-04');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (15, 16, 15, '2026-04-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (16, 13, 16, '2026-04-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (17, 12, 17, '2026-04-23');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (18, 1, 18, '2026-05-01');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (19, 15, 19, '2026-05-08');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (20, 18, 20, '2026-05-14');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (21, 16, 21, '2026-05-21');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (22, 4, 22, '2026-05-28');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (23, 3, 23, '2026-06-05');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (24, 2, 24, '2026-06-11');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (25, 5, 25, '2026-06-18');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (26, 10, 26, '2026-06-25');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (27, 12, 27, '2026-07-02');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (28, 17, 28, '2026-07-09');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (29, 14, 29, '2026-07-16');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (30, 18, 40, '2026-07-23');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (31, 7, 1, '2026-02-05');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (32, 2, 3, '2026-02-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (33, 15, 1, '2026-03-22');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (34, 1, 13, '2026-03-02');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (35, 5, 2, '2026-03-15');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (36, 9, 2, '2026-04-18');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (37, 8, 12, '2026-04-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (38, 6, 11, '2026-04-20');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (39, 17, 11, '2026-04-30');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (40, 13, 6, '2026-02-28');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (41, 14, 6, '2026-05-25');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (42, 12, 4, '2026-05-15');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (43, 10, 13, '2026-05-20');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (44, 16, 9, '2026-06-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (45, 18, 12, '2026-08-02');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (46, 19, 24, '2026-08-14');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (47, 20, 1, '2026-09-05');


--
-- TOC entry 3911 (class 0 OID 0)
-- Dependencies: 219
-- Name: authors_author_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.authors_author_id_seq', 50, true);


--
-- TOC entry 3912 (class 0 OID 0)
-- Dependencies: 235
-- Name: book_categories_book_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.book_categories_book_category_id_seq', 151, true);


--
-- TOC entry 3913 (class 0 OID 0)
-- Dependencies: 221
-- Name: books_book_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.books_book_id_seq', 50, true);


--
-- TOC entry 3914 (class 0 OID 0)
-- Dependencies: 223
-- Name: categories_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.categories_category_id_seq', 30, true);


--
-- TOC entry 3915 (class 0 OID 0)
-- Dependencies: 227
-- Name: ratings_rating_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.ratings_rating_id_seq', 5, true);


--
-- TOC entry 3916 (class 0 OID 0)
-- Dependencies: 229
-- Name: reviews_review_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.reviews_review_id_seq', 30, true);


--
-- TOC entry 3917 (class 0 OID 0)
-- Dependencies: 231
-- Name: user_favorites_user_favorite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.user_favorites_user_favorite_id_seq', 40, true);


--
-- TOC entry 3918 (class 0 OID 0)
-- Dependencies: 233
-- Name: users_read_user_read_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.users_read_user_read_id_seq', 47, true);


--
-- TOC entry 3919 (class 0 OID 0)
-- Dependencies: 225
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.users_user_id_seq', 20, true);


--
-- TOC entry 3711 (class 2606 OID 33104)
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (author_id);


--
-- TOC entry 3729 (class 2606 OID 33228)
-- Name: book_categories book_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.book_categories
    ADD CONSTRAINT book_categories_pkey PRIMARY KEY (book_category_id);


--
-- TOC entry 3713 (class 2606 OID 33118)
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (book_id);


--
-- TOC entry 3715 (class 2606 OID 33131)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (category_id);


--
-- TOC entry 3719 (class 2606 OID 33154)
-- Name: ratings ratings_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.ratings
    ADD CONSTRAINT ratings_pkey PRIMARY KEY (rating_id);


--
-- TOC entry 3721 (class 2606 OID 33167)
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (review_id);


--
-- TOC entry 3725 (class 2606 OID 33240)
-- Name: users_read unique_user_read; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_read
    ADD CONSTRAINT unique_user_read UNIQUE (user_fk, book_fk);


--
-- TOC entry 3723 (class 2606 OID 33190)
-- Name: user_favorites user_favorites_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_favorites_pkey PRIMARY KEY (user_favorite_id);


--
-- TOC entry 3717 (class 2606 OID 33141)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 3727 (class 2606 OID 33210)
-- Name: users_read users_read_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_read
    ADD CONSTRAINT users_read_pkey PRIMARY KEY (user_read_id);


--
-- TOC entry 3730 (class 2606 OID 33119)
-- Name: books author_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT author_fk FOREIGN KEY (author_fk) REFERENCES public.authors(author_id);


--
-- TOC entry 3739 (class 2606 OID 33229)
-- Name: book_categories book_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.book_categories
    ADD CONSTRAINT book_fk FOREIGN KEY (book_fk) REFERENCES public.books(book_id);


--
-- TOC entry 3732 (class 2606 OID 33178)
-- Name: reviews book_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT book_fk FOREIGN KEY (book_fk) REFERENCES public.books(book_id);


--
-- TOC entry 3735 (class 2606 OID 33196)
-- Name: user_favorites book_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT book_fk FOREIGN KEY (book_fk) REFERENCES public.books(book_id);


--
-- TOC entry 3737 (class 2606 OID 33216)
-- Name: users_read book_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_read
    ADD CONSTRAINT book_fk FOREIGN KEY (book_fk) REFERENCES public.books(book_id);


--
-- TOC entry 3740 (class 2606 OID 33234)
-- Name: book_categories category_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.book_categories
    ADD CONSTRAINT category_fk FOREIGN KEY (category_fk) REFERENCES public.categories(category_id);


--
-- TOC entry 3731 (class 2606 OID 33142)
-- Name: users currently_reading_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT currently_reading_fk FOREIGN KEY (currently_reading_fk) REFERENCES public.books(book_id);


--
-- TOC entry 3733 (class 2606 OID 33173)
-- Name: reviews rating_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT rating_fk FOREIGN KEY (rating_fk) REFERENCES public.ratings(rating_id);


--
-- TOC entry 3734 (class 2606 OID 33168)
-- Name: reviews user_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT user_fk FOREIGN KEY (user_fk) REFERENCES public.users(user_id);


--
-- TOC entry 3736 (class 2606 OID 33191)
-- Name: user_favorites user_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_fk FOREIGN KEY (user_fk) REFERENCES public.users(user_id);


--
-- TOC entry 3738 (class 2606 OID 33211)
-- Name: users_read user_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_read
    ADD CONSTRAINT user_fk FOREIGN KEY (user_fk) REFERENCES public.users(user_id);


-- Completed on 2026-12-02 13:40:13 CET

--
-- PostgreSQL database dump complete
--

\unrestrict ml6rvPrjtpO9lL7yXr4deINW7Bw1sGDOUuyvl5D2e5pfpOrx2FwHfZZWFp4o6o4

