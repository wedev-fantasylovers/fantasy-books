import styles from "./BookCard.module.css";
export default function BookCard({ title, author }) {
  return (
    <div className={styles.bookcard}>
      <div className={styles.image}></div>
      <div className={styles.textbox}>
        <h3>{title}</h3>
        <p>{author}</p>
        <p>Button</p>
      </div>
    </div>
  );
}
