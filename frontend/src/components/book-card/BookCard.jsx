import styles from "./BookCard.module.css";
export default function BookCard({ book }) {
  return (
    <div className={styles.bookcard}>
      <div className={styles.image}></div>
      <div className={styles.textbox}>
        <h3>The Way of kings</h3>
        <p>Brandon Sanderson</p>
        <p>Button</p>
      </div>
    </div>
  );
}
