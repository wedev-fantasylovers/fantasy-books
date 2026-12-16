import styles from "./Accordion.module.css";

export default function Accordion({ title, children }) {
  return (
    <div className={styles.accordion}>
      <details>
        <summary>
          <h3>{title}</h3>
        </summary>
        {children}
      </details>
    </div>
  );
}
