import { useEffect, useState } from "react";
import { useParams, Link } from "react-router";
import { fetchSingleBook } from "../../apiFacade";

import BoxContainer from "../ui/BoxContainer";
import CategoryLabel from "../category-label/CategoryLabel";
import CtaButton from "../button/CtaButton";
import Rating from "../rating/Rating";
import Accordion from "../accordion/Accordion";
import Review from "../review/Review";
import BookshelfAdd from "./BookshelfAdd";
import NavBack from "../ui/NavBack";
import styles from "./SingleBook.module.css";

export default function SingleBook() {
  const { id } = useParams();
  const [singleBook, setSingleBook] = useState(null);
  const [addedBook, setAddedBook] = useState(false);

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
          />
        )}
        {!addedBook && (
          <>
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
                  text=" Add to bookshelf"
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
                  <Accordion title="Reviews">
                    {singleBook.reviews.map((review) => (
                      <Review
                        key={review.id}
                        user={review.user}
                        description={review.description}
                        dateCreated={review.date_created}
                      />
                    ))}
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
