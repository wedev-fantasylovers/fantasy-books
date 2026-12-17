import styles from "./Rating.module.css";
import { StarIcon } from "../icons/StarIcon";
import { useState } from "react";
export default function StarRatingInput({ registration, value }) {
  const [hoverd, setHoverd] = useState(0);
  const selected = Number(value) || 0;
  const shown = hoverd || selected;
  return (
    <fieldset
      className={styles.starsRow}
      onMouseLeave={() => {
        setHoverd(0);
      }}
    >
      <legend>Leave your rating</legend>
      {[1, 2, 3, 4, 5].map((number) => (
        <label key={number} onMouseEnter={() => setHoverd(number)}>
          <input type="radio" id={`star${number}`} value={number} className={styles.hidden} aria-label={`${number} out of 5 stars`} {...registration} />
          <StarIcon filled={number <= shown} />
        </label>
      ))}
    </fieldset>
  );
}
