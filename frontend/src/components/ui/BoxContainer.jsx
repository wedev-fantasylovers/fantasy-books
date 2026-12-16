import styles from "./BoxContainer.module.css";

export default function BoxContainer({ children }) {
  return (
    <div className={styles.box}>
      <div className="deco-frame"></div>
      <div className={styles.boxContent}>{children}</div>
    </div>
  );
}
