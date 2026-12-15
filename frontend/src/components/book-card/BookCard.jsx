import styles from "./BookCard.module.css";
import Button from "../button/Button";
export default function BookCard({ title, author, buttonText = "Read More", buttonPath = "/" }) {
  return (
    <div className={styles.bookcard}>
      <div className={styles.image}></div>
      <div className={styles.textbox}>
        <h3>{title}</h3>
        <p>{author}</p>
        <Button text={buttonText} path={buttonPath} />
      </div>
    </div>
  );
}
