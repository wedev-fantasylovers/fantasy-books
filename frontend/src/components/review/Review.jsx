import Rating from "../rating/Rating";
import styles from "./Review.module.css";
import { MoonIcon } from "../icons/MoonIcon";
import formatDate from "../utils/formatDate";
import CtaButton from "../button/CtaButton";
export default function Review({ user, description, dateCreated, bookTitle, isMine, rating, bookshelf = false, ...props }) {
  const newDate = formatDate(dateCreated);
  return (
    <div className={styles.reviewContent}>
      {(bookshelf || isMine) && <CtaButton text="Delete review" {...props} />}
      <div className={styles.details}>
        <div>
          <MoonIcon />
        </div>
        <div className={styles.text}>
          <Rating score={rating} singelReview={true} />
          {!bookshelf && <h2>{user}</h2>}
          {bookshelf && <h2>{bookTitle}</h2>}
          <p>{newDate}</p>
        </div>
      </div>
      <p>{description}</p>
    </div>
  );
}
