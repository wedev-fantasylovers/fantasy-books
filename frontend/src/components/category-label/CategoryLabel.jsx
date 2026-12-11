import styles from "./CategoryLabel.module.css";

export default function CategoryLabel() {
  return (
    <div className={styles.container}>
      <div className={styles.category}>
        <p>Smut</p>
      </div>
      <div className={styles.category}>
        <p>Dark fantasy</p>
      </div>
      <div className={styles.category}>
        <p>Edventure</p>
      </div>
    </div>
  );
}
