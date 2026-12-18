import { useEffect, useState } from "react";
import { useParams, Link } from "react-router";
import { deleteReview, fetchBookshelf, fetchSingleBook } from "../../apiFacade";

import BoxContainer from "../../components/ui/BoxContainer";
import CategoryLabel from "../../components/category-label/CategoryLabel";
import CtaButton from "../../components/button/CtaButton";
import Rating from "../../components/rating/Rating";
import Accordion from "../../components/accordion/Accordion";
import Review from "../../components/review/Review";
import BookshelfAdd from "./BookshelfAdd";
import NavBack from "../../components/ui/NavBack";
import styles from "./SingleBook.module.css";
import { useOutletContext } from "react-router";

export default function SingleBook() {
  const { id } = useParams();
  const [singleBook, setSingleBook] = useState(null);
  const [addedBook, setAddedBook] = useState(false);
  const [errorMessage, setErrorMessage] = useState("");
  const { bookshelf, setBookshelf, user } = useOutletContext();

  function getShelfStatus(bookshelf, bookId) {
    const shelves = [];
    if (bookshelf?.currentlyReading?.bookId === bookId) shelves.push("Currently reading");
    if (bookshelf?.favorites?.some((book) => book.bookId === bookId)) shelves.push("Want to read");
    if (bookshelf?.readBooks?.some((book) => book.bookId === bookId)) shelves.push("Read");
    return shelves;
  }
  const shelves = getShelfStatus(bookshelf, Number(id));
  console.log(shelves);
  useEffect(() => {
    async function loadBook() {
      const singleBookData = await fetchSingleBook(id);
      setSingleBook(singleBookData);
    }

    loadBook();
  }, [id]);

  if (!singleBook) return <p>Loading book...</p>;

  const reviews = singleBook.reviews ?? [];
  const averageRating = reviews.length ? reviews.reduce((sum, review) => sum + Number(review.rating), 0) / reviews.length : 0;
  const reviewsAmount = reviews.length;
  return (
    <section>
      <NavBack> [ ← All books ]</NavBack>
      <BoxContainer>
        {addedBook && (
          <BookshelfAdd
            setAddedBook={setAddedBook}
            id={id}
            title={singleBook.title}
            shelves={shelves}
          />
        )}
        {!addedBook && (
          <>
            {shelves.length > 0 && <p>On your bookshelf status: {shelves}</p>}
            <div className={`heading ${styles.heading}`}>
              <h1>{singleBook.title}</h1>

              <Link to={`?searchAuthor=${singleBook.author}`}>
                <p className={styles.authorName}>{singleBook.author}</p>
              </Link>
            </div>
            <div className={styles.bookContent}>
              <div>
                <img
                  className={styles.bookImage}
                  src={singleBook.image}
                  alt={`${singleBook.title} image`}
                />
              </div>

              <div className={styles.bookDetails}>
                <Rating
                  score={averageRating}
                  reviewsAmount={reviewsAmount}
                />
                <div className={styles.bookDescription}>
                  <h2>Description</h2>
                  <p>{singleBook.description}</p>
                </div>
                <CtaButton
                  onClick={() => {
                    setAddedBook(true);
                    console.log(addedBook);
                  }}
                  className={styles.button}
                  text={shelves.length > 0 ? `Change bookshelf status` : `Add to bookshelf`}
                />

                {singleBook.series && <h4>Series: {singleBook.series}</h4>}

                <div className={styles.bookCategories}>
                  {singleBook.categories.map((category) => (
                    <CategoryLabel
                      key={category.id}
                      name={category.name}
                    />
                  ))}
                </div>
                <div className={styles.reviews}>
                  <p>{errorMessage}</p>
                  <Accordion title="Reviews">
                    {singleBook.reviews.map((review) => {
                      const isMine = bookshelf?.reviews?.some((myReview) => myReview.id === review.id);

                      return (
                        <Review
                          key={review.id}
                          user={review.user}
                          description={review.description}
                          dateCreated={review.date_created}
                          rating={review.rating}
                          isMine={isMine}
                          onClick={async () => {
                            const remove = await deleteReview(user.user_id, review.id);
                            if (!remove) {
                              setErrorMessage("Could not delete this review");
                            }
                            setErrorMessage("");
                            setBookshelf(await fetchBookshelf(user.user_id));
                            setSingleBook(await fetchSingleBook(id));
                          }}
                        />
                      );
                    })}
                  </Accordion>
                </div>
              </div>
            </div>
          </>
        )}
      </BoxContainer>
    </section>
  );
}
