import { useOutletContext } from "react-router";
import BookCard from "../../components/book-card/BookCard";
import styles from "./BookShelf.module.css";
import NavButton from "../../components/button/NavButton";
import { deleteReview, fetchBookshelf, removeCurrentlyReading, removeRead, removeWantToRead } from "../../apiFacade";
import { useState } from "react";
import Review from "../../components/review/Review";
export default function BookShelf() {
  const { user, bookshelf, setBookshelf } = useOutletContext();
  const [errorMessage, setErrorMessage] = useState("");
  if (!user || !bookshelf) return <p>Loading...</p>;
  const readBooksLength = bookshelf.readBooks.length;
  const wantToReadLength = bookshelf.favorites.length;
  const revewsLength = bookshelf.reviews.length;

  return (
    <section className={styles.bookshelfsection}>
      <h1>{`@${user.username}´s bookshelf`}</h1>
      <p>{errorMessage}</p>
      <div className={styles.overview}>
        <div>
          <h2>{wantToReadLength ? wantToReadLength : `0`}</h2>
          <p>Want to read</p>
        </div>
        <div>
          <h2>{readBooksLength ? readBooksLength : `0`}</h2>
          <p>Read</p>
        </div>
        <div>
          <h2>{revewsLength ? revewsLength : `0`}</h2>
          <p>Reviews</p>
        </div>
      </div>
      <h3>{bookshelf.currentlyReading ? `I´m currently reading:` : `I´m not reading a book ringt now`}</h3>
      <div className={styles.info}>
        {bookshelf.currentlyReading && (
          <div className={styles.scrollcontainer}>
            <BookCard
              bookshelf={true}
              shelfType="wantToRead"
              title={bookshelf.currentlyReading.title}
              author={bookshelf.currentlyReading.author}
              buttonPath={`/books/${bookshelf.currentlyReading.bookId}`}
              onRemove={async () => {
                const remove = await removeCurrentlyReading(user.user_id);
                setErrorMessage("");
                if (!remove) {
                  setErrorMessage("Could not remove book from bookshelf");
                }
                setBookshelf(await fetchBookshelf(user.user_id));
              }}
            />
          </div>
        )}
        {!bookshelf.currentlyReading && (
          <div>
            <NavButton
              text="Find books"
              path="/all-books"
            />
          </div>
        )}
      </div>
      <h3>{bookshelf.favorites.length > 0 ? `Book´s i want to read:` : `I don´t have any book´s on my want to read list:`}</h3>
      <div className={styles.info}>
        {bookshelf.favorites && (
          <div className={styles.scrollcontainer}>
            {bookshelf.favorites.map((book) => (
              <BookCard
                bookshelf={true}
                shelfType="wantToRead"
                key={book.bookId}
                title={book.title}
                author={book.author}
                buttonPath={`/books/${book.bookId}`}
                onRemove={async () => {
                  const remove = await removeWantToRead(user.user_id, book.bookId);
                  setErrorMessage("");
                  if (!remove) {
                    setErrorMessage("Could not remove book from bookshelf");
                  }
                  setBookshelf(await fetchBookshelf(user.user_id));
                }}
              />
            ))}
          </div>
        )}
        {!bookshelf.favorites.length && (
          <div>
            <NavButton
              text="Find books"
              path="/all-books"
            />
          </div>
        )}
      </div>
      <h3>{bookshelf.readBooks.length > 0 ? `Book´s I´ve read:` : `I have not read any book´s yet:`}</h3>
      <div className={styles.info}>
        {bookshelf.readBooks && (
          <div className={styles.scrollcontainer}>
            {bookshelf.readBooks.map((book) => (
              <BookCard
                bookshelf={true}
                shelfType="read"
                key={book.bookId}
                title={book.title}
                author={book.author}
                buttonPath={`/books/${book.bookId}`}
                onRemove={async () => {
                  setErrorMessage("");
                  const remove = await removeRead(user.user_id, book.bookId);
                  if (!remove) {
                    setErrorMessage("Could not remove book from bookshelf");
                  }
                  setBookshelf(await fetchBookshelf(user.user_id));
                }}
              />
            ))}
          </div>
        )}
        {!bookshelf.readBooks.length && (
          <div>
            <NavButton
              text="Find books"
              path="/all-books"
            />
          </div>
        )}
      </div>
      {bookshelf.reviews.length > 0 && (
        <div>
          <h2>My reviews</h2>
          <div>
            {bookshelf.reviews.map((review) => (
              <Review
                key={review.id}
                dateCreated={review.dateCreated}
                bookTitle={review.bookTitle}
                rating={review.rating}
                description={review.description}
                bookshelf={true}
                onClick={async () => {
                  setErrorMessage("");
                  const remove = await deleteReview(user.user_id, review.id);
                  if (!remove) {
                    setErrorMessage("Could not delete review");
                  }
                  setBookshelf(await fetchBookshelf(user.user_id));
                }}
              />
            ))}
          </div>
        </div>
      )}
    </section>
  );
}
