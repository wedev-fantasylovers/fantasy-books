import styles from "./PopOver.module.css";

export default function PopOver({ id, children }) {
  return (
    <div
      popover="auto"
      id={id}
      className={styles.popOver}>
      <div className="deco-frame"></div>
      <div className={styles.boxContent}>{children}</div>
    </div>
  );
}
