# Read me dokument

## Webprogrammering - Fullstack og Databaser 1 - WEB

### Overordnet informasjon

**Gruppemedlemmer:**

**Fult navn:**  
Rosalina Hundahl Frey

**Github brugernavn:**  
kimaerakode

**Fult navn:**  
Ragnhild Myrvang Gulbraar

**Github brugernavn:**  
ragu0002

**Prosjektes navn:**  
Fantasy Lovers

**Kort beskrivelse:**  
Fantasy Lovers er en applikasjon som hjelper fantasy lesere med å gemme bøker de vil lese, har lest og leser. Samt å kunne se andre brukeres reviews og ratings legge igjen sine egne.

**Screenshot:**

---

## Frontend

Clone/fork git repository. I VsCode åpner du kun frontend mappen. Deretter åpner du en ny terminal og skriver:

```bash
npm i
```

Derefter skriver du:

```bash
npm run dev
```

Download databasen som zipfil og unzip i din ønskede mappe. Oprett den i DBMS med brukeren fantasylover og passord magic. Du kan bruke denne SQL statmenten:

```sql
CREATE USER fantasylover WITH PASSWORD 'magic'
```

### Oversigt over komponenter – komponenthierarki
/fantasybooks
├── /frontend
│   ├── /src
│   │   ├── /components        # UI Components (Forms, Navbar, Buttons etc.)
│   │   ├── /pages             # App pages (Login, Home, All Books, Single Book, Bookshelf, Profile, Not Found Page)
│   │   ├── global.css         # Global styles
│   │   ├── App.jsx            # Main routing setup
│   │   └── main.jsx           # React entry point
│   ├── public/                # Public assets (icons, logos)
│   ├── index.html             # Template HTML structure
│   ├── vite.config.js         # Contains build and development settings for the Vite bundler
│   └── package.json           # Lists frontend project dependencies, scripts, and metadata
│
├── /backend
│   ├── /api-test              # Test HTTP-requests in Bruno
│   ├── /database              # Database copy
│   ├── /routes                # Express routes
│   ├── /repositories          # Repository files
│   ├── /services              # Service files
│   ├── /controllers           # Controller files
│   ├── /objects               # Classes: review.js , user.js
│   ├── app.js                 # Main Express server entry
│   ├── db.js                  # PG Pool
│   └── package.json           # Lists backend project dependencies, scripts, and metadata for Node.js
│   └── pseudocode.md          # Pseudocode for /services
│
└── README.md                  # Project docs

### Wireframes over alle sider / komponenter.

---

## Backend

Clone/fork git repository. I VsCode åpner du kun backend mappen. Deretter åpner du en ny terminal og skriver:

```bash
npm i
```

Derefter lag en .env dokument å skriv følgende:

```env
PGHOST=localhost
PGPORT=5432
PGDATABASE=fantasybooks
PGUSER=fantasylover
PGPASSWORD=magic
```

Download databasen som zipfil og unzip i din ønskede mappe. Oprett den i DBMS med brukeren fantasylover og passord magic. Du kan bruke denne SQL statmenten:

```sql
CREATE USER fantasylover WITH PASSWORD 'magic'
```

Deretter kan du åpne terminalen å skrive:

```bash
npm start
```

### Arkitektur, mappestruktur og navngivning backend

Vi har brukt denne artikkelen: https://restfulapi.net/resource-naming/ som inspirasjon når det kommer til reglene vi har satt opp for å navngi våre URI paths.

I en path bruker man alltid flertall selvom man skal bruke den til å hente en enkel kilde. Her sier man for eksempel "/users" for en collection og "/users/{user_id}" for singelton.

Projektet følger en layered architecture, derfor har hvert lag sin egen mappe. Andre funktionaliter såsom errorhandling har også sin egen mappe.

- Errorhandling
- dtos
- Repositories
- Controllers
- Services
- Routes
- api-test

### Navngivning af filer (backend)

Alle mapper og filer navngives med lowercase, utenom Dtos og HTTPerrors filene. .

**Controllers, repositories, routers, services, DTO's**

Form: `name.role.js`

Eksempel: `books.repository.js`

### Pseudokode til service funksjonene våre:

---

# API beskrivelse

## Books 

### GET all books ("/books"): 

Hva vi vil få fra databasen, med en 200. Hvis feil 500

**Response:**

```json
[
  {
    "book_id": 1,
    "title": "The Hobbit",
    "description": "A reluctant hobbit joins a company of dwarves to reclaim their mountain home from a dragon.",
    "series": "Middle-earth",
    "publisher": "HarperCollins",
    "page_count": 310,
    "audio_length": { "hours": 11, "minutes": 8 },
    "language": "English",
    "image": null,
    "author": "J.R.R. Tolkien",
    "categories": [
      { "category_id": 1, "name": "Adventure" },
      { "category_id": 7, "name": "Dragons" },
      { "category_id": 14, "name": "Quest" }
    ],
    "reviews": [
      {
        "review_id": 1,
        "user_id": 9,
        "username": "hobbitfan",
        "rating": 5,
        "description": "A cozy classic. Bilbo is such a lovable hero.",
        "date_created": "2026-01-12"
      }
    ]
  },
  {
    "book_id": 2,
    "title": "A Game of Thrones",
    "description": "Noble houses fight for the Iron Throne while an ancient threat gathers in the north.",
    "series": "A Song of Ice and Fire",
    "publisher": "Bantam Books",
    "page_count": 694,
    "audio_length": { "hours": 33, "minutes": 46 },
    "language": "English",
    "image": null,
    "author": "George R.R. Martin",
    "categories": [
      { "category_id": 9, "name": "Epic Fantasy" },
      { "category_id": 16, "name": "Political Intrigue" },
      { "category_id": 17, "name": "War" }
    ],
    "reviews": [
      {
        "review_id": 2,
        "user_id": 6,
        "username": "grimdarkgreg",
        "rating": 5,
        "description": "Brutal, gripping and impossible to put down.",
        "date_created": "2026-01-18"
      }
    ]
  }
]
```

### GET single book ("/books/:id"): 

Hva vi vil få fra databasen, med en 200. Hvis boken ikke eksisterer 404. Kan ikke connecte til database 500.

**Response:**

```json
{
  "book_id": 1,
  "title": "The Hobbit",
  "description": "A reluctant hobbit joins a company of dwarves to reclaim their mountain home from a dragon.",
  "series": "Middle-earth",
  "publisher": "HarperCollins",
  "page_count": 310,
  "audio_length": { "hours": 11, "minutes": 8 },
  "language": "English",
  "image": null,
  "author": "J.R.R. Tolkien",
  "categories": [
    { "category_id": 1, "name": "Adventure" },
    { "category_id": 7, "name": "Dragons" },
    { "category_id": 14, "name": "Quest" }
  ],
  "reviews": [
    {
      "review_id": 1,
      "user_id": 9,
      "username": "hobbitfan",
      "rating": 5,
      "description": "A cozy classic. Bilbo is such a lovable hero.",
      "date_created": "2026-01-12"
    }
  ]
}
```

### GET books based on category ("/books/category/:id"): 

**Response:**

```json
[
  {
    "book_id": 40,
    "title": "Circe",
    "author": "Madeline Miller",
    "category": "Slow Burn"
  },
  {
    "book_id": 33,
    "title": "Magic's Pawn",
    "author": "Mercedes Lackey",
    "category": "Slow Burn"
  },
  {
    "book_id": 42,
    "title": "Sabriel",
    "author": "Garth Nix",
    "category": "Slow Burn"
  },
  {
    "book_id": 26,
    "title": "Uprooted",
    "author": "Naomi Novik",
    "category": "Slow Burn"
  }
]
```

---

## Users 

### GET single user ("/users/:id") 

Hva vi vil få fra databasen, med en 200. Hvis brukeren ikke eksisterer 404. Kan ikke koble til databasen 500.

**Response:**

```json
{
  "user_id": 1,
  "username": "dragonrider92",
  "firstname": "Emma",
  "lastname": "Hansen",
  "user_created": "2011-05-11"
}
```

### GET user_bookshelf ("/users/:id/bookshelf") 

**Response:**

```json
{
  "currentlyReading": {
    "bookId": 5,
    "title": "A Wizard of Earthsea",
    "author": "Ursula K. Le Guin"
  },
  "readBooks": [
    {
      "bookId": 3,
      "title": "The Way of Kings",
      "author": "Brandon Sanderson"
    },
    {
      "bookId": 11,
      "title": "The Eye of the World",
      "author": "Robert Jordan"
    },
    {
      "bookId": 12,
      "title": "The Lion, the Witch and the Wardrobe",
      "author": "C.S. Lewis"
    },
    {
      "bookId": 16,
      "title": "The Sword of Shannara",
      "author": "Terry Brooks"
    },
    {
      "bookId": 23,
      "title": "The Poppy War",
      "author": "R.F. Kuang"
    },
    {
      "bookId": 32,
      "title": "The Coming of Conan the Cimmerian",
      "author": "Robert E. Howard"
    },
    {
      "bookId": 50,
      "title": "The Mists of Avalon",
      "author": "Marion Zimmer Bradley"
    }
  ],
  "favorites": [
    {
      "bookId": 4,
      "title": "The Name of the Wind",
      "author": "Patrick Rothfuss"
    },
    {
      "bookId": 8,
      "title": "The Fifth Season",
      "author": "N.K. Jemisin"
    },
    {
      "bookId": 22,
      "title": "The Lies of Locke Lamora",
      "author": "Scott Lynch"
    },
    {
      "bookId": 35,
      "title": "Eragon",
      "author": "Christopher Paolini"
    }
  ],
  "reviews": [
    {
      "id": 3,
      "bookTitle": "The Way of Kings",
      "bookId": 3,
      "description": "The worldbuilding is incredible, but it is a long read.",
      "rating": 4,
      "dateCreated": "2026-01-24T23:00:00.000Z"
    },
    {
      "id": 23,
      "bookTitle": "The Poppy War",
      "bookId": 23,
      "description": "Dark, intense and unforgettable.",
      "rating": 5,
      "dateCreated": "2026-06-06T22:00:00.000Z"
    }
  ]
}
```

### POST single user ("/users/:id") 

**Objektet vi sender inn til databasen:**

```json
{
  "username": "bilbobuster2000",
  "firstname": "Jens",
  "lastname": "Lauritzen",
  "user_created": "2018-06-11"
}
```

Hva vi skal få tilbake med 200. Hvis det er noe galt med req 400. noe galt med databasen 500.

**Response:**

```json
{
  "user_id": 90,
  "username": "bilbobuster2000",
  "firstname": "Jens",
  "lastname": "Lauritzen",
  "user_created": "2018-06-11"
}
```

### DELETE single user ("/users/:id") 

Får tilbake 200. Hvis id ikke eksisterer 404. hvis det er problemer med databasen 500.

### PATCH single user ("/users/:id") 

**Objektet vi sender inn til databasen:**

```json
{
  "firstname": "Jens",
  "lastname": "Lauritzen",
}
```

Det vi får tilbake med en 200. Hvis det er noe galt med req 400, hvis id ikke eksisterer 404. hvis det er problem med databasen 500.

**Response:**

```json
{
  "user_id": 91,
  "username": "bilbobuster2000",
  "firstname": "Jens",
  "lastname": "Lauritzen",
  "user_created": "2018-06-11"
}
```

### POST single review ("users/:id/reviews") 

Sender til databasen:

```json
{
  "description": "Not for me at all!",
  "date_created": "2026-05-03",
  "book_id": 30,
  "rating_id": 1
}
```

Får tilbake med 200. hvis noe gikk galt databasen 500.

**Response:**

```json
{
  "user_id": 1,
}
```

### DELETE single review ("users/:userId/reviews/:reviewId") 

Får tilbake 200. Hvis id ikke eksisterer 404. hvis det er problemer med databasen 500.

### PUT single favorite ("users/:userId/favorites/:bookId") 

Får tilbake med 200. hvis noe gikk galt databasen 500.

**Response:**

```json
{
  "user_id": 1,
  "book_id": 3
}
```

### DELETE single favorite ("users/:userId/favorites/:bookId") 

Får tilbake 200. Hvis id ikke eksisterer 404. hvis det er problemer med databasen 500.

### PATCH currently reading ("users/:userID/currently-reading/:bookId") 

Sender dette til databasen

får tilbake med 200. Hvis boken ikke eksisterer 404, hvis det er noe galt med req 400 hvis den ikke er koblet til databasen 500.

```json
"A Wizard of Earthsea"
```

### POST single read ("users/:userId/read/:bookId") 

```json
{ "finish_date": "2011-05-11" }
```

Får tilbake:

```json
{
  "user_id": 1,
  "book_id": 3
}
```

---

## Categories 

### GET all categories ("/categories"): 

Hva vi vil få fra databasen, med en 200. Hvis feil 500

**Response:**

```json
[
  { "category_id": 1, "name": "Adventure" },
  { "category_id": 7, "name": "Dragons" },
  { "category_id": 9, "name": "Epic Fantasy" }
]
```

### GET single categories ("/categories/:id"): 

Hva vi vil få fra databasen, med en 200. Hvis kategorien ikke eksisterer 404. Kan ikke connecte til database 500.

**Response:**

```json
{
  "category_id": 1,
  "name": "Adventure"
}
```

---

## Database

Download databasen som zipfil og unzip i din ønskede mappe. Oprett den i DBMS med brukeren fantasylover og passord magic. Du kan bruke denne SQL statmenten:

```sql
CREATE USER fantasylover WITH PASSWORD 'magic'
```
