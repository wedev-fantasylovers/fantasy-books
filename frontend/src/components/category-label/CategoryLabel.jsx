import styles from "./CategoryLabel.module.css";

export default function CategoryLabel({ name }) {
  return (
    <div
    
      className={styles.container}>
      <div className={styles.category}>
        <p>{name}</p>
      </div>
    </div>
  );
}
