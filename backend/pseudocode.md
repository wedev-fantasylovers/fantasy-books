# Pseudocode for /services

# Books service

**[books.service.js](http://books.service.js)**

### `getBook(id)`

Finner den enkelte boken basert på id.

- Sjekker om boken eksisterer.
- Hvis den eksisterer skal man finne hvilke kategorier boken har og hvilke reviews den har. Hvis den har reviews og kategorier blir de lagt til i objektet.

### `getAllBooks(limit, offset, sortBy, sortDir)`

Hent alle bøkene.

- Vi lager et array som heter booksWithDetails.
- For hver bok som blir hentet sender vi den gjennom getBook(id) for å få med oss reviews og kategoriene til alle bøkene og putter det inne i booksWithDetails arrayet.
- Sender bøkene med reviews og kategori tilbake til controller.

### `searchBookTitles(searchQuary)`

Hente bøkene som har blitt søkt på. Vi lager et array som heter booksWithDetails.

- For hver bok som blir hentet sender vi den gjennom getBook(id) for å få med oss reviews og kategoriene til alle bøkene og putter det inne i booksWithDetails arrayet.
- Sender bøkene med reviews og kategori tilbake til controller.

### `searchBookAuthor(searchQuary)`

Akkurat samme som med searchBookTitles. Den enste forskjellen er at det kaller en annen funksjon i repositoryet som ser etter author i stede for title.

---

# Category service

**[category.service.js](http://category.service.js)**

### `getCategoryBooks(id)`

- Se om kategorien eksisterer.
- Hvis den eksisterer finn bøkene som inneholder den kategorien.

---

# User service

**[user.service.js](http://user.service.js)**

### `getUser(id)`

Se om brukeren eksisterer. Hvis den gjør sendes den til controller

### `getBookshelf(id)`

- Se om brukeren eksisterer.
- Hvis den eksisterer skal man finne boken den valgte brukeren har på sin currently reading, favorites, read og hvilke reviews de har skrevet.

Hvis de ikke har noen bok på currently reading skal den vise tomt objekt hvis ikke skal den vise bookId, title og author.

Med readBooks, favorites og reviews skal den enten vise tomt array hvis bruker ikke har noe og hvis ikke skal den vise en liste av objekter. Til bøkene med det samme som currently reading og til reviews reviewid, bookTittle, bookId,description, rating og dateCreated.

### `createUser(user)`

Lag en ny bruker. Fisk ut det nye id til brukeren og oprett en ny bokhylle for brukeren. Bruk getUser(id) funksjonen til å sende den nye brukeren til controller.

### `updateUser(id, updateUserData)`

Oppdater brukeren. Hent brukeren med getUser(id) og send den til controller.

### `deleteUser(id)`

Fjern alle bøkene brukeren har på favorites og alle bøkene på read og reviews deretter sletter den brukeren sin bookshelf og til slutt sletter selve brukeren.

### `createReview(review)`

Opprett review. Se om det gikk godt og send enten id til den nye reviewen eller null

### `addFavorite(userId, bookId)`

- Se om brukeren allerede har boken på currentlyReading eller read listen sin. Hvis den har det så fjern boken fra de listene.
- Dersom det har det ser vi om brukeren har flere en 10 bøker på sin favoritt liste dersom de ikke har det blir den opprettet og hvis ikke blir den det sendt en error.
- Når det har blitt gjort legger man til boken i favoritt tabellen. Så sjekker vi om det nye id har blitt opprettet.

## User service

### UpdateCurrentlyReading(bookId, userId)

1. Hvis bookId er null:
   - Fjern den bog som er currentlyReading
     - Hvis den lykkes med at fjerne, return true. Ellers return null.

2. Hent Favorite og Read books
   - Hvis bogen er en Favorite:
     - Fjern den fra favorites
   - Hvis bogen er Read:
     - Fjern den fra Read
3. Sæt bogen som currentlyReading
   - Hvis fejl:
     - return null

4. Find den opdaterede bog
   - Returnér bogens title

### AddRead(userId, bookId, finishDate)

1. Hent user's currentlyReading og favorites.

2. Hvis bogen er en favorite:
   - Fjern den fra favorites

3. Hvis bogen er currentlyReading:
   - Opdater currentlyReading til at være tom

4. Føj bogen til Read med finishDate
   - Hvis fejl, return null

5. Returner det nye id (newReadId).
