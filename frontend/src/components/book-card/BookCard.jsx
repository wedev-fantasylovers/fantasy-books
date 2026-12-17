import styles from "./BookCard.module.css";
import CtaButton from "../button/CtaButton";
import NavButton from "../button/NavButton";
export default function BookCard({ title, author, buttonText = "Read More", buttonPath = "/", bookshelf = false, ...props }) {
  return (
    <div className={styles.bookcard}>
      {bookshelf && <CtaButton text="Remove from bookshelf" {...props} />}
      <div className={styles.image}></div>
      <div className={styles.textbox}>
        <h3>{title}</h3>
        <p>{author}</p>
        <NavButton text={buttonText} path={buttonPath} />
      </div>
    </div>
  );
}
