import styles from "./CategoryLabel.module.css";

export default function CategoryLabel({ name, checked, onChange }) {
  return (
    <label className={styles.container}>
      <input type="checkbox" checked={checked} onChange={onChange} />
      <div className={styles.category}>
        <p>{name}</p>
      </div>
    </label>
  );
}
