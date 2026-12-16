import { StarIcon } from "../icons/StarIcon";
import styles from "./Rating.module.css";
import { Link } from "react-router";

export default function Rating({ score = 0, reviewsAmount = 0 }) {
  const filledCount = Math.max(0, Math.min(5, Math.round(Number(score) || 0)));

  return (
    <Link to="#reviews">
      <div className={styles.rating}>
        <div
          className={styles.starsRow}
          aria-label={`${filledCount} out of 5 stars`}>
          {Array.from({ length: 5 }, (_, index) => (
            <StarIcon
              key={index}
              filled={index < filledCount}
            />
          ))}
        </div>
        <span className={styles.reviewCount}>({reviewsAmount})</span>
      </div>
    </Link>
  );
}
