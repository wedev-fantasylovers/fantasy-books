# Pseudocode for /services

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
