--
-- PostgreSQL database dump
--

\restrict svCuaYjxJSJeTr645EYpGkWgWwnNVZyUWCjFsdEEt87M1ef5nAbMTl0JC3Xl1B6

-- Dumped from database version 18.6 (Postgres.app)
-- Dumped by pg_dump version 18.6 (Postgres.app)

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
-- Name: authors; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.authors (
    author_id integer NOT NULL,
    firstname character varying(50) CONSTRAINT authors_firsname_not_null NOT NULL,
    lastname character varying(50) NOT NULL
);


ALTER TABLE public.authors OWNER TO fantasylover;

--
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
-- Name: book_categories; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.book_categories (
    book_id integer CONSTRAINT book_categories_book_fk_not_null NOT NULL,
    category_id integer NOT NULL
);


ALTER TABLE public.book_categories OWNER TO fantasylover;

--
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
    author_id integer
);


ALTER TABLE public.books OWNER TO fantasylover;

--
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
-- Name: categories; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.categories (
    category_id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.categories OWNER TO fantasylover;

--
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
-- Name: ratings; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.ratings (
    rating_id integer NOT NULL,
    rating integer NOT NULL
);


ALTER TABLE public.ratings OWNER TO fantasylover;

--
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
-- Name: reviews; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.reviews (
    review_id integer NOT NULL,
    description character varying(500),
    date_created date CONSTRAINT reviews_date_crated_not_null NOT NULL,
    user_id integer CONSTRAINT reviews_user_fk_not_null NOT NULL,
    rating_id integer CONSTRAINT reviews_rating_fk_not_null NOT NULL,
    book_id integer CONSTRAINT reviews_book_fk_not_null NOT NULL
);


ALTER TABLE public.reviews OWNER TO fantasylover;

--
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
-- Name: user_favorites; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.user_favorites (
    user_id integer CONSTRAINT user_favorites_user_fk_not_null NOT NULL,
    book_id integer NOT NULL
);


ALTER TABLE public.user_favorites OWNER TO fantasylover;

--
-- Name: users; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(50) NOT NULL,
    firstname character varying(50) NOT NULL,
    lastname character varying(50) NOT NULL,
    user_created date NOT NULL
);


ALTER TABLE public.users OWNER TO fantasylover;

--
-- Name: users_bookshelf; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.users_bookshelf (
    user_id integer NOT NULL,
    currently_reading_id integer
);


ALTER TABLE public.users_bookshelf OWNER TO fantasylover;

--
-- Name: users_read; Type: TABLE; Schema: public; Owner: fantasylover
--

CREATE TABLE public.users_read (
    user_id integer CONSTRAINT users_read_user_fk_not_null NOT NULL,
    book_id integer CONSTRAINT users_read_book_fk_not_null NOT NULL,
    finish_date date NOT NULL
);


ALTER TABLE public.users_read OWNER TO fantasylover;

--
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
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (51, 'Rebecca', 'Yarros');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (52, 'Holly', 'Black');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (53, 'Brent', 'Weeks');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (54, 'Patricia A.', 'McKillip');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (55, 'Ken', 'Liu');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (56, 'Anthony', 'Ryan');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (57, 'Robert Jackson', 'Bennett');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (58, 'Tasha', 'Suri');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (59, 'Alix E.', 'Harrow');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (60, 'Katherine', 'Addison');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (61, 'Sabaa', 'Tahir');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (62, 'Josiah', 'Bancroft');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (63, 'Django', 'Wexler');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (64, 'Maggie', 'Stiefvater');
INSERT INTO public.authors OVERRIDING SYSTEM VALUE VALUES (65, 'Ben', 'Aaronovitch');


--
-- Data for Name: book_categories; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (1, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (1, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (1, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (2, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (2, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (2, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (3, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (3, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (3, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (4, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (4, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (4, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (5, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (5, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (5, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (6, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (6, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (6, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (7, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (7, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (7, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (8, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (8, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (8, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (9, 12);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (9, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (9, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (10, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (10, 20);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (10, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (11, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (11, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (11, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (12, 29);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (12, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (12, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (13, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (13, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (13, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (14, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (14, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (14, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (15, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (15, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (15, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (16, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (16, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (16, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (17, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (17, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (17, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (18, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (18, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (18, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (19, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (19, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (19, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (20, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (20, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (20, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (21, 12);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (21, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (21, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (22, 26);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (22, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (22, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (23, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (23, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (23, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (24, 11);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (24, 13);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (24, 3);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (24, 2);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (25, 11);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (25, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (25, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (26, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (26, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (26, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (27, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (27, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (27, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (28, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (28, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (28, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (29, 29);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (29, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (29, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (30, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (30, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (30, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (31, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (31, 22);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (31, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (32, 30);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (32, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (32, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (33, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (33, 21);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (33, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (34, 20);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (34, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (34, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (35, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (35, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (35, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (36, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (36, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (36, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (37, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (37, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (37, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (38, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (38, 13);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (38, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (39, 29);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (39, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (39, 26);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (40, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (40, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (40, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (41, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (41, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (41, 22);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (42, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (42, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (42, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (43, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (43, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (43, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (44, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (44, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (44, 21);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (45, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (45, 3);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (45, 21);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (46, 12);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (46, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (46, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (47, 12);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (47, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (47, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (48, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (48, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (48, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (49, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (49, 11);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (49, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (50, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (50, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (50, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (51, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (51, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (51, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (52, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (52, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (52, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (53, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (53, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (53, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (54, 26);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (54, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (54, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (55, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (55, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (55, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (56, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (56, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (56, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (57, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (57, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (57, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (58, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (58, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (58, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (59, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (59, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (59, 21);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (60, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (60, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (60, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (61, 12);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (61, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (61, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (62, 13);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (62, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (62, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (63, 29);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (63, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (63, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (64, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (64, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (64, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (65, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (65, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (65, 6);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (66, 8);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (66, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (66, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (67, 11);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (67, 13);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (67, 2);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (68, 26);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (68, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (68, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (69, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (69, 13);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (69, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (70, 29);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (70, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (70, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (71, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (71, 11);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (71, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (72, 7);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (72, 11);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (72, 2);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (73, 13);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (73, 2);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (73, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (74, 13);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (74, 2);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (74, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (75, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (75, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (75, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (76, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (76, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (76, 23);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (77, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (77, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (77, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (78, 19);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (78, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (78, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (79, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (79, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (79, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (80, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (80, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (80, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (81, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (81, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (81, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (82, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (82, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (82, 9);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (83, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (83, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (83, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (84, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (84, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (84, 18);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (85, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (85, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (85, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (86, 21);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (86, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (86, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (87, 27);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (87, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (87, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (88, 29);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (88, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (88, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (89, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (89, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (89, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (90, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (90, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (90, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (91, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (91, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (91, 10);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (92, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (92, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (92, 21);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (93, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (93, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (93, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (94, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (94, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (94, 14);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (95, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (95, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (95, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (96, 17);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (96, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (96, 16);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (97, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (97, 1);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (97, 15);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (98, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (98, 5);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (98, 4);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (99, 20);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (99, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (99, 25);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (100, 20);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (100, 24);
INSERT INTO public.book_categories OVERRIDING SYSTEM VALUE VALUES (100, 25);


--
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
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (51, 'The Fellowship of the Ring', 'A quiet hobbit inherits a ring that the Dark Lord wants, and a small company sets out to destroy it.', 'The Lord of the Rings', 'Allen & Unwin', 423, '19:00:00', 'English', NULL, 1);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (52, 'A Clash of Kings', 'Rival claimants carve up the realm while a comet burns in the sky and winter draws closer.', 'A Song of Ice and Fire', 'Bantam Books', 768, '37:30:00', 'English', NULL, 2);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (53, 'Words of Radiance', 'The war on the Shattered Plains turns, and old oaths come due for a soldier and a scholar.', 'The Stormlight Archive', 'Tor Books', 1087, '48:15:00', 'English', NULL, 3);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (54, 'Mistborn: The Final Empire', 'A street thief with a hidden gift joins a crew plotting to overthrow an immortal emperor.', 'Mistborn', 'Tor Books', 541, '24:50:00', 'English', NULL, 3);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (55, 'The Wise Man''s Fear', 'The legendary wizard tells of his travels far from the university, and of a royal court and a warrior people.', 'The Kingkiller Chronicle', 'DAW Books', 994, '42:50:00', 'English', NULL, 4);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (56, 'The Tombs of Atuan', 'A young priestess guards ancient tombs until a stranger arrives carrying a light of his own.', 'Earthsea', 'Atheneum Books', 163, '05:30:00', 'English', NULL, 5);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (57, 'Small Gods', 'A novice is the only true believer left in a god who has been reduced to a tortoise.', 'Discworld', 'Gollancz', 384, '10:30:00', 'English', NULL, 6);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (58, 'Mort', 'A farm boy becomes an apprentice to Death and starts to take the job into his own hands.', 'Discworld', 'Gollancz', 316, '08:45:00', 'English', NULL, 6);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (59, 'Royal Assassin', 'Fitz is caught between his king, his oath and a court that wants him gone as the Red Ships raid.', 'Farseer Trilogy', 'Bantam Spectra', 675, '24:00:00', 'English', NULL, 7);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (60, 'The Obelisk Gate', 'A mother trains her daughter while the world keeps breaking, and learns what the obelisks are for.', 'The Broken Earth', 'Orbit', 448, '14:30:00', 'English', NULL, 8);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (61, 'Before They Are Hanged', 'Three war fronts, a doomed expedition to the edge of the world, and a torturer still on the job.', 'The First Law', 'Gollancz', 441, '18:20:00', 'English', NULL, 9);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (62, 'Stardust', 'A young man crosses the wall into Faerie to fetch a fallen star and finds it is a woman.', NULL, 'Spike', 248, '07:30:00', 'English', NULL, 10);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (63, 'Prince Caspian', 'The four children are called back to a Narnia that has forgotten its own magic.', 'The Chronicles of Narnia', 'Geoffrey Bles', 223, '05:50:00', 'English', NULL, 12);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (64, 'Harry Potter and the Chamber of Secrets', 'A second year at school brings a mysterious voice in the walls and a warning carved in blood.', 'Harry Potter', 'Bloomsbury', 251, '09:00:00', 'English', NULL, 13);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (65, 'Blood of Elves', 'The witcher takes charge of a girl with dangerous power while the northern kingdoms edge toward war.', 'The Witcher', 'Gollancz', 398, '11:30:00', 'English', NULL, 14);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (66, 'Babel', 'A boy from Canton is brought to Oxford to study translation, the engine of an empire''s silver-working magic.', NULL, 'Harper Voyager', 545, '21:00:00', 'English', NULL, 23);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (67, 'A Court of Mist and Fury', 'A survivor of a terrible bargain struggles to heal and finds her way to a very different court.', 'A Court of Thorns and Roses', 'Bloomsbury', 626, '21:30:00', 'English', NULL, 24);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (68, 'Six of Crows', 'A criminal prodigy assembles a crew of outcasts for a heist that seems impossible.', 'Six of Crows', 'Henry Holt', 465, '15:20:00', 'English', NULL, 25);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (69, 'Spinning Silver', 'A moneylender''s daughter makes a boast that draws the attention of the cold king of the Staryk.', NULL, 'Del Rey', 466, '17:40:00', 'English', NULL, 26);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (70, 'The Subtle Knife', 'Two children from different worlds meet in a city of ghosts and discover a blade that cuts between realities.', 'His Dark Materials', 'Scholastic UK', 326, '09:50:00', 'English', NULL, 29);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (71, 'Iron Flame', 'The second year at Basgiath is harder, and the truth about the war is worse than anyone admitted.', 'The Empyrean', 'Red Tower Books', 640, '25:30:00', 'English', NULL, 51);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (72, 'Fourth Wing', 'A frail cadet is forced into a brutal war college where dragons choose their riders, or kill them.', 'The Empyrean', 'Red Tower Books', 498, '20:50:00', 'English', NULL, 51);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (73, 'The Wicked King', 'Holding power over a young king is one thing; keeping it is another, as betrayals pile up.', 'The Folk of the Air', 'Little, Brown and Company', 336, '10:30:00', 'English', NULL, 52);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (74, 'The Cruel Prince', 'A mortal girl raised in the Faerie court is determined to earn a place among the people who despise her.', 'The Folk of the Air', 'Little, Brown and Company', 370, '10:30:00', 'English', NULL, 52);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (75, 'Shadow''s Edge', 'Kylar tries to leave the killing behind, but a rising king and a looming war will not let him.', 'Night Angel', 'Orbit', 672, '25:00:00', 'English', NULL, 53);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (76, 'The Way of Shadows', 'An orphan from the slums apprentices himself to the city''s deadliest assassin.', 'Night Angel', 'Orbit', 645, '24:30:00', 'English', NULL, 53);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (77, 'The Riddle-Master of Hed', 'A prince of a quiet farmland sets out to win a riddle game and learns what his three stars mean.', 'Riddle-Master', 'Ballantine Books', 262, NULL, 'English', NULL, 54);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (78, 'The Forgotten Beasts of Eld', 'A reclusive sorceress raising strange creatures is drawn out of hiding to care for a small child.', NULL, 'Atheneum Books', 217, NULL, 'English', NULL, 54);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (79, 'The Wall of Storms', 'A new queen faces an invading fleet and the weight of an empire her predecessor left behind.', 'The Dandelion Dynasty', 'Saga Press', 752, '31:00:00', 'English', NULL, 55);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (80, 'The Grace of Kings', 'A bandit and a nobleman overthrow an empire together, then find themselves on opposite sides.', 'The Dandelion Dynasty', 'Saga Press', 624, '26:00:00', 'English', NULL, 55);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (81, 'Tower Lord', 'Frontier lords and old enemies close in as the realm''s oldest secrets begin to surface.', 'Raven''s Shadow', 'Ace', 640, '26:00:00', 'English', NULL, 56);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (82, 'Blood Song', 'A boy sold to a martial order grows into the most feared swordsman of his generation.', 'Raven''s Shadow', 'Ace', 624, '24:30:00', 'English', NULL, 56);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (83, 'City of Blades', 'A war hero turned reluctant investigator is sent to a city where a new god may be stirring.', 'The Divine Cities', 'Broadway Books', 480, '15:30:00', 'English', NULL, 57);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (84, 'City of Stairs', 'A spy investigates a murder in a city whose gods were destroyed by the people they once ruled.', 'The Divine Cities', 'Broadway Books', 452, '14:30:00', 'English', NULL, 57);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (85, 'Realm of Ash', 'The aftermath of a ruinous war leaves a princess and a rebel on the trail of a lost power.', 'The Burning Kingdoms', 'Orbit', 464, '14:00:00', 'English', NULL, 58);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (86, 'Empire of Sand', 'A young woman with forbidden desert magic is forced into service to a powerful empire.', 'The Burning Kingdoms', 'Orbit', 480, '14:00:00', 'English', NULL, 58);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (87, 'The Once and Future Witches', 'Three estranged sisters in 1893 America try to bring magic back through suffrage and spellwork.', NULL, 'Redhook', 528, '15:30:00', 'English', NULL, 59);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (88, 'The Ten Thousand Doors of January', 'A girl discovers a book that suggests doors to other worlds are real, and that she may be a door too.', NULL, 'Redhook', 372, '11:30:00', 'English', NULL, 59);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (89, 'The Witness for the Dead', 'A man who can speak to the recently dead investigates a death that nobody wants examined.', 'The Cemeteries of Amalo', 'Tor Books', 336, '11:00:00', 'English', NULL, 60);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (90, 'The Goblin Emperor', 'The youngest, most overlooked son of an emperor wakes up as emperor and must survive the court.', NULL, 'Tor Books', 446, '15:00:00', 'English', NULL, 60);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (91, 'A Torch Against the Night', 'Two fugitives cross a hostile land while the empire hunts them and darker powers wake.', 'An Ember in the Ashes', 'Razorbill', 452, '14:30:00', 'English', NULL, 61);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (92, 'An Ember in the Ashes', 'A scholar''s sister and a soldier in training are caught up in a ruthless empire''s games.', 'An Ember in the Ashes', 'Razorbill', 446, '14:30:00', 'English', NULL, 61);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (93, 'Arm of the Sphinx', 'Senlin, now a captain, sails a ship-borne fortress and a conspiracy through the tower.', 'The Books of Babel', 'Orbit', 480, '14:30:00', 'English', NULL, 62);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (94, 'Senlin Ascends', 'A mild-mannered headmaster loses his bride in a vast tower of strange worlds and starts to climb.', 'The Books of Babel', 'Orbit', 448, '13:30:00', 'English', NULL, 62);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (95, 'The Shadow Throne', 'A palace coup and an unrest-torn capital test the loyalty of a young queen''s fiercest ally.', 'The Shadow Campaigns', 'Roc', 512, '17:30:00', 'English', NULL, 63);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (96, 'The Thousand Names', 'Two officers in a desert colony war face rebels, desert tribes and a very old magic.', 'The Shadow Campaigns', 'Roc', 512, '17:30:00', 'English', NULL, 63);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (97, 'The Scorpio Races', 'On an island where deadly sea horses come ashore each autumn, a rider and a racer enter the same race.', NULL, 'Scholastic', 409, '13:00:00', 'English', NULL, 64);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (98, 'The Raven Boys', 'A girl who always sees other people''s deaths sees a boy''s, and joins his search for a sleeping king.', 'The Raven Cycle', 'Scholastic', 409, '12:00:00', 'English', NULL, 64);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (99, 'Moon Over Soho', 'A jazz musician''s death and a string of similar cases lead Peter into the clubs of Soho.', 'Rivers of London', 'Gollancz', 384, '10:00:00', 'English', NULL, 65);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (100, 'Rivers of London', 'A young constable who sees a ghost is recruited into London''s tiny department of magic.', 'Rivers of London', 'Gollancz', 392, '10:30:00', 'English', NULL, 65);


--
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
-- Data for Name: ratings; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (1, 1);
INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (2, 2);
INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (3, 3);
INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (4, 4);
INSERT INTO public.ratings OVERRIDING SYSTEM VALUE VALUES (5, 5);


--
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
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (17, 'Comfort reading at its best.', '2026-04-25', 12, 4, 17);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (18, 'I loved the dragons, less so the pacing.', '2026-05-03', 1, 4, 18);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (19, 'Slow, but the payoff is worth it.', '2026-05-10', 15, 4, 19);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (20, 'A haunting story about identity and loss.', '2026-05-16', 18, 5, 20);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (21, 'Too many characters for me to keep track of.', '2026-05-23', 16, 2, 21);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (22, 'Clever heists and great banter between the crew.', '2026-05-30', 4, 5, 22);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (23, 'Dark, intense and unforgettable.', '2026-06-07', 3, 5, 23);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (24, 'Spicy, addictive and I could not stop reading.', '2026-06-13', 2, 5, 24);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (26, 'Like a fairy tale you do not want to end.', '2026-06-27', 10, 5, 26);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (29, 'Not what I expected, but I am glad I read it.', '2026-07-18', 14, 3, 29);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (30, 'A feast for fans of Greek myth. Circe is wonderful.', '2026-07-25', 18, 5, 40);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (32, 'Favorite book of all time', '2026-12-17', 45, 5, 13);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (33, 'Not my cup of tea', '2026-12-17', 45, 1, 20);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (35, 'Read it in one weekend. Bilbo is the perfect reluctant hero.', '2026-11-11', 47, 5, 1);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (36, 'Still holds up. The first book is the coziest of the series.', '2026-12-06', 47, 4, 13);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (37, 'The Watch is chaos and I love every minute of it.', '2026-11-15', 48, 5, 6);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (38, 'Gripping, but I had to keep a character list.', '2026-11-26', 48, 4, 2);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (39, 'Atmospheric and a little creepy, in the best way.', '2026-11-21', 49, 5, 26);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (40, 'Gorgeous retelling. The voice of Circe stays with you.', '2026-12-15', 49, 4, 40);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (41, 'Lovely writing, but the main character is a bit too perfect.', '2026-11-23', 50, 3, 4);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (43, 'Not for me. The romance overshadowed the plot.', '2026-11-26', 51, 2, 24);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (44, 'Fun magic system and a great sense of place.', '2026-12-13', 51, 4, 39);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (45, 'Dark, funny and sharply written. Glokta is unforgettable.', '2026-12-08', 52, 5, 9);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (46, 'Nostalgic, but the pacing is uneven.', '2026-12-10', 53, 3, 18);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (47, 'Dense and witty. Takes patience but rewards it.', '2026-12-06', 54, 4, 37);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (48, 'Dropped into the deep end with no map. I gave up halfway.', '2026-12-04', 56, 2, 21);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (50, 'A comforting, empowering read.', '2026-12-05', 55, 4, 41);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (51, 'Solid classic fantasy, if a bit predictable.', '2026-12-15', 58, 3, 15);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (52, 'Short and stylish, but a bit too bleak for me.', '2026-12-17', 61, 3, 30);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (53, 'Necromancy done right. Loved the bells.', '2026-12-18', 62, 5, 42);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (54, 'The best opening chapter I have read in years.', '2026-12-15', 64, 5, 8);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (55, 'Smart, and surprisingly emotional at the end.', '2026-12-18', 66, 4, 29);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (56, 'Easy to read and the Darkling is fun, but the plot is predictable.', '2026-12-07', 57, 3, 25);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (57, 'Folklore, winter and a heroine who refuses to be tamed. Perfect.', '2026-12-10', 59, 5, 38);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (58, 'Noir with wizards. Harry''s sarcasm carries the whole book.', '2026-12-11', 60, 4, 34);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (59, 'Read it aloud to my niece and she wanted another chapter every night.', '2026-12-14', 63, 5, 12);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (60, 'Fast, funny and a great way into Greek myth.', '2026-12-17', 65, 4, 36);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (61, 'Fun and fast, but I wanted more plot and less romance.', '2026-08-15', 19, 3, 24);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (62, 'Where it all started for me. I reread it every winter.', '2026-10-13', 22, 5, 1);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (63, 'Great dragons, but it borrows a lot from other fantasy.', '2026-11-09', 44, 3, 35);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (64, 'Faerie romance done right. I ordered the sequel immediately.', '2026-12-13', 23, 5, 24);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (65, 'A strange road trip. I liked the ideas more than the plot.', '2026-12-14', 57, 3, 10);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (66, 'A fairy-tale forest that actually feels dangerous.', '2026-12-16', 59, 4, 26);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (67, 'Dragons in Ankh-Morpork. What is not to love?', '2026-12-18', 60, 5, 6);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (68, 'Rereading it as an adult was even better than I remembered.', '2026-12-18', 65, 5, 13);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (69, 'Long setup, but the Two Rivers chapters are lovely.', '2026-04-21', 6, 3, 11);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (70, 'Calcifer is the best character. No contest.', '2026-07-03', 12, 5, 27);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (71, 'Sharp satire hiding inside a dragon story.', '2026-05-26', 14, 4, 6);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (72, 'Not as grim as advertised, but the banter is great.', '2026-06-11', 16, 4, 9);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (73, 'Simple, but the winter-without-Christmas idea still gets me.', '2026-08-03', 18, 4, 12);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (74, 'Huge, but worth every page. The ending of Kaladin''s arc!', '2026-02-11', 2, 5, 3);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (75, 'The perfect autumn read.', '2026-09-06', 20, 5, 1);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (76, 'Pure comfort. I could reread it forever.', '2026-03-03', 1, 5, 13);
INSERT INTO public.reviews OVERRIDING SYSTEM VALUE VALUES (78, 'The Watch is the funniest corner of Discworld.', '2026-03-01', 13, 5, 6);


--
-- Data for Name: user_favorites; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (1, 35);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (1, 49);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (2, 26);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (2, 38);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (3, 4);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (3, 8);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (4, 31);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (4, 30);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (6, 46);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (6, 47);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (7, 27);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (7, 42);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (8, 40);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (8, 37);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (9, 12);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (9, 50);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (10, 24);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (10, 45);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (11, 14);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (11, 15);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (12, 13);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (12, 41);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (13, 33);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (13, 34);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (14, 5);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (14, 43);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (15, 20);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (15, 37);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (16, 48);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (16, 3);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (17, 4);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (17, 23);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (18, 36);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (18, 50);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (19, 26);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (19, 39);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (20, 12);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (20, 13);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (1, 2);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (23, 14);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (23, 27);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (23, 31);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (45, 18);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (45, 17);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (47, 3);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (47, 11);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (48, 7);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (48, 19);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (49, 5);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (49, 43);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (50, 22);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (50, 31);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (51, 27);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (51, 49);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (52, 8);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (52, 23);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (53, 11);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (53, 35);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (54, 20);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (54, 45);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (55, 38);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (55, 42);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (56, 9);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (56, 22);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (57, 49);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (57, 39);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (58, 3);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (58, 4);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (59, 24);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (59, 45);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (60, 22);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (60, 36);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (61, 14);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (61, 32);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (62, 27);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (62, 26);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (63, 11);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (63, 19);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (64, 47);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (64, 20);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (65, 35);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (65, 48);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (66, 38);
INSERT INTO public.user_favorites OVERRIDING SYSTEM VALUE VALUES (66, 50);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (2, 'bookwormlise', 'Lise', 'Nielsen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (3, 'moonlitreader', 'Sofie', 'Andersen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (4, 'swordandsorcery', 'Magnus', 'Larsen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (6, 'grimdarkgreg', 'Gregers', 'Jensen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (7, 'wizardofwords', 'Oliver', 'Kristiansen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (8, 'shelfgoblin', 'Nora', 'Berg', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (9, 'hobbitfan', 'Jonas', 'Olsen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (10, 'romantasy_rose', 'Rosa', 'Christensen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (11, 'questforcoffee', 'Anders', 'Sørensen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (12, 'pagesandpotions', 'Freja', 'Rasmussen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (13, 'dungeondave', 'David', 'Mortensen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (14, 'ravenclawreader', 'Maja', 'Eriksen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (15, 'elvenlibrarian', 'Thea', 'Johansen', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (16, 'orcsandtea', 'Henrik', 'Lund', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (17, 'storm_light', 'Karl', 'Dahl', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (18, 'mythmaker', 'Astrid', 'Møller', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (19, 'nightingalenina', 'Nina', 'Holm', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (20, 'lostinnarnia', 'Mads', 'Kjær', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (22, 'thefellowship420', 'Ola', 'Henrikzen', '2018-06-11');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (1, 'dragonrider92', 'Lisa', 'Marie', '2026-12-07');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (45, 'baddie_nr_1', 'Rosalina', 'tester', '2026-12-16');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (23, 'teamCarlisle', 'anonymous1%', 'twilightLover', '2026-12-11');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (44, 'lizzardhero2', 'Steven', 'Herring', '2016-06-11');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (46, 'fae_queen', 'Frederikke', 'Rasmussen', '2026-12-18');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (47, 'ashenquill', 'Emil', 'Pedersen', '2026-11-02');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (48, 'dragonhoardhannah', 'Hannah', 'Poulsen', '2026-11-05');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (49, 'runesandtea', 'Ida', 'Thomsen', '2026-11-09');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (50, 'the_last_bard', 'Villads', 'Frederiksen', '2026-11-12');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (51, 'ravenmoonrae', 'Rikke', 'Vestergaard', '2026-11-15');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (52, 'tomeknight', 'Mikkel', 'Schmidt', '2026-11-18');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (53, 'wyrmwhisperer', 'Sebastian', 'Holst', '2026-11-21');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (54, 'inkandember', 'Clara', 'Bech', '2026-11-24');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (55, 'cozyfantasycat', 'Emma', 'Clausen', '2026-11-27');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (56, 'goblinmodegus', 'Gustav', 'Nygaard', '2026-11-30');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (57, 'elderscrollsella', 'Ella', 'Madsen', '2026-12-02');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (58, 'palantirpeter', 'Peter', 'Kruse', '2026-12-04');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (59, 'faeringfreya', 'Freya', 'Lauridsen', '2026-12-06');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (60, 'mage_of_aarhus', 'Tobias', 'Winther', '2026-12-08');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (61, 'bladeandbook', 'Lasse', 'Friis', '2026-12-09');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (62, 'sorceress_sif', 'Sif', 'Bruun', '2026-12-10');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (63, 'hobbitholehanne', 'Hanne', 'Mikkelsen', '2026-12-12');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (64, 'darkacademiadan', 'Daniel', 'Overgaard', '2026-12-13');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (65, 'questlog_katrine', 'Katrine', 'Skov', '2026-12-15');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (66, 'witchinglucy', 'Lucy', 'Bertelsen', '2026-12-17');


--
-- Data for Name: users_bookshelf; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.users_bookshelf VALUES (2, 24);
INSERT INTO public.users_bookshelf VALUES (3, 3);
INSERT INTO public.users_bookshelf VALUES (4, 11);
INSERT INTO public.users_bookshelf VALUES (6, 9);
INSERT INTO public.users_bookshelf VALUES (7, 13);
INSERT INTO public.users_bookshelf VALUES (8, NULL);
INSERT INTO public.users_bookshelf VALUES (9, 1);
INSERT INTO public.users_bookshelf VALUES (10, 38);
INSERT INTO public.users_bookshelf VALUES (11, 6);
INSERT INTO public.users_bookshelf VALUES (12, 27);
INSERT INTO public.users_bookshelf VALUES (13, NULL);
INSERT INTO public.users_bookshelf VALUES (14, 13);
INSERT INTO public.users_bookshelf VALUES (15, 5);
INSERT INTO public.users_bookshelf VALUES (16, 21);
INSERT INTO public.users_bookshelf VALUES (17, 3);
INSERT INTO public.users_bookshelf VALUES (18, 40);
INSERT INTO public.users_bookshelf VALUES (19, 38);
INSERT INTO public.users_bookshelf VALUES (20, NULL);
INSERT INTO public.users_bookshelf VALUES (22, NULL);
INSERT INTO public.users_bookshelf VALUES (1, 10);
INSERT INTO public.users_bookshelf VALUES (44, NULL);
INSERT INTO public.users_bookshelf VALUES (45, NULL);
INSERT INTO public.users_bookshelf VALUES (46, NULL);
INSERT INTO public.users_bookshelf VALUES (47, 7);
INSERT INTO public.users_bookshelf VALUES (48, 18);
INSERT INTO public.users_bookshelf VALUES (49, NULL);
INSERT INTO public.users_bookshelf VALUES (50, 21);
INSERT INTO public.users_bookshelf VALUES (51, 38);
INSERT INTO public.users_bookshelf VALUES (52, 3);
INSERT INTO public.users_bookshelf VALUES (53, 2);
INSERT INTO public.users_bookshelf VALUES (54, 40);
INSERT INTO public.users_bookshelf VALUES (55, 26);
INSERT INTO public.users_bookshelf VALUES (56, 31);
INSERT INTO public.users_bookshelf VALUES (57, 24);
INSERT INTO public.users_bookshelf VALUES (58, 11);
INSERT INTO public.users_bookshelf VALUES (59, 49);
INSERT INTO public.users_bookshelf VALUES (60, NULL);
INSERT INTO public.users_bookshelf VALUES (61, 22);
INSERT INTO public.users_bookshelf VALUES (62, 33);
INSERT INTO public.users_bookshelf VALUES (63, 1);
INSERT INTO public.users_bookshelf VALUES (64, 23);
INSERT INTO public.users_bookshelf VALUES (65, NULL);
INSERT INTO public.users_bookshelf VALUES (66, 27);


--
-- Data for Name: users_read; Type: TABLE DATA; Schema: public; Owner: fantasylover
--

INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (9, 1, '2026-01-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (6, 2, '2026-01-16');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (3, 3, '2026-01-22');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (11, 4, '2026-01-30');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (15, 5, '2026-02-07');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (11, 6, '2026-02-12');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (4, 7, '2026-02-18');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (17, 8, '2026-02-25');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (6, 9, '2026-03-03');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (8, 10, '2026-03-09');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (4, 11, '2026-03-15');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (20, 12, '2026-03-22');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (7, 13, '2026-03-28');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (14, 14, '2026-04-04');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (16, 15, '2026-04-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (13, 16, '2026-04-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (12, 17, '2026-04-23');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (1, 18, '2026-05-01');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (15, 19, '2026-05-08');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (18, 20, '2026-05-14');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (16, 21, '2026-05-21');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (4, 22, '2026-05-28');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (3, 23, '2026-06-05');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (2, 24, '2026-06-11');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (10, 26, '2026-06-25');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (12, 27, '2026-07-02');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (17, 28, '2026-07-09');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (14, 29, '2026-07-16');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (18, 40, '2026-07-23');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (7, 1, '2026-02-05');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (2, 3, '2026-02-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (15, 1, '2026-03-22');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (1, 13, '2026-03-02');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (9, 2, '2026-04-18');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (8, 12, '2026-04-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (6, 11, '2026-04-20');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (17, 11, '2026-04-30');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (13, 6, '2026-02-28');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (14, 6, '2026-05-25');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (12, 4, '2026-05-15');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (10, 13, '2026-05-20');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (16, 9, '2026-06-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (18, 12, '2026-08-02');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (19, 24, '2026-08-14');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (20, 1, '2026-09-05');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (45, 13, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (45, 20, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (45, 4, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (45, 3, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (45, 14, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (47, 1, '2026-11-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (47, 5, '2026-11-20');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (47, 12, '2026-11-28');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (47, 13, '2026-12-05');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (48, 6, '2026-11-14');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (48, 2, '2026-11-25');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (48, 35, '2026-12-03');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (48, 49, '2026-12-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (49, 26, '2026-11-20');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (49, 27, '2026-11-30');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (49, 38, '2026-12-08');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (49, 40, '2026-12-14');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (50, 4, '2026-11-22');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (50, 7, '2026-12-01');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (50, 14, '2026-12-11');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (51, 24, '2026-11-25');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (51, 25, '2026-12-02');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (51, 39, '2026-12-12');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (52, 2, '2026-11-30');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (52, 9, '2026-12-07');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (52, 11, '2026-12-16');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (53, 6, '2026-11-26');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (53, 16, '2026-12-02');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (53, 18, '2026-12-09');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (54, 12, '2026-11-30');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (54, 37, '2026-12-05');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (54, 38, '2026-12-12');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (55, 13, '2026-11-29');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (55, 41, '2026-12-04');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (55, 28, '2026-12-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (56, 21, '2026-12-03');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (56, 46, '2026-12-09');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (56, 47, '2026-12-15');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (57, 25, '2026-12-06');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (57, 10, '2026-12-13');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (58, 1, '2026-12-08');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (58, 15, '2026-12-14');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (58, 17, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (59, 38, '2026-12-09');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (59, 26, '2026-12-15');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (60, 34, '2026-12-10');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (60, 6, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (61, 9, '2026-12-11');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (61, 30, '2026-12-16');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (62, 43, '2026-12-12');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (62, 42, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (63, 12, '2026-12-13');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (63, 5, '2026-12-18');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (64, 8, '2026-12-14');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (64, 4, '2026-12-18');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (65, 36, '2026-12-16');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (65, 13, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (66, 29, '2026-12-17');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (66, 40, '2026-12-18');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (22, 1, '2026-10-12');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (23, 24, '2026-12-12');
INSERT INTO public.users_read OVERRIDING SYSTEM VALUE VALUES (44, 35, '2026-11-08');


--
-- Name: authors_author_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.authors_author_id_seq', 65, true);


--
-- Name: books_book_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.books_book_id_seq', 100, true);


--
-- Name: categories_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.categories_category_id_seq', 30, true);


--
-- Name: ratings_rating_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.ratings_rating_id_seq', 5, true);


--
-- Name: reviews_review_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.reviews_review_id_seq', 78, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fantasylover
--

SELECT pg_catalog.setval('public.users_user_id_seq', 66, true);


--
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (author_id);


--
-- Name: book_categories book_categories_id; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.book_categories
    ADD CONSTRAINT book_categories_id PRIMARY KEY (book_id, category_id);


--
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (book_id);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (category_id);


--
-- Name: ratings ratings_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.ratings
    ADD CONSTRAINT ratings_pkey PRIMARY KEY (rating_id);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (review_id);


--
-- Name: users_read unique_user_read; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_read
    ADD CONSTRAINT unique_user_read UNIQUE (user_id, book_id);


--
-- Name: user_favorites user_favorites_id; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_favorites_id PRIMARY KEY (user_id, book_id);


--
-- Name: users_read user_read_id; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_read
    ADD CONSTRAINT user_read_id PRIMARY KEY (book_id, user_id);


--
-- Name: users_bookshelf users_bookshelf_pk; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_bookshelf
    ADD CONSTRAINT users_bookshelf_pk PRIMARY KEY (user_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_unique; Type: CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_unique UNIQUE (username);


--
-- Name: books author_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT author_fk FOREIGN KEY (author_id) REFERENCES public.authors(author_id);


--
-- Name: book_categories book_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.book_categories
    ADD CONSTRAINT book_fk FOREIGN KEY (book_id) REFERENCES public.books(book_id);


--
-- Name: reviews book_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT book_fk FOREIGN KEY (book_id) REFERENCES public.books(book_id);


--
-- Name: user_favorites book_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT book_fk FOREIGN KEY (book_id) REFERENCES public.books(book_id);


--
-- Name: users_read book_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_read
    ADD CONSTRAINT book_fk FOREIGN KEY (book_id) REFERENCES public.books(book_id);


--
-- Name: book_categories category_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.book_categories
    ADD CONSTRAINT category_fk FOREIGN KEY (category_id) REFERENCES public.categories(category_id);


--
-- Name: users_bookshelf currently_reading_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_bookshelf
    ADD CONSTRAINT currently_reading_fk FOREIGN KEY (currently_reading_id) REFERENCES public.books(book_id);


--
-- Name: reviews rating_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT rating_fk FOREIGN KEY (rating_id) REFERENCES public.ratings(rating_id);


--
-- Name: reviews user_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT user_fk FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- Name: user_favorites user_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.user_favorites
    ADD CONSTRAINT user_fk FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- Name: users_bookshelf user_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_bookshelf
    ADD CONSTRAINT user_fk FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- Name: users_read user_fk; Type: FK CONSTRAINT; Schema: public; Owner: fantasylover
--

ALTER TABLE ONLY public.users_read
    ADD CONSTRAINT user_fk FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

\unrestrict svCuaYjxJSJeTr645EYpGkWgWwnNVZyUWCjFsdEEt87M1ef5nAbMTl0JC3Xl1B6

