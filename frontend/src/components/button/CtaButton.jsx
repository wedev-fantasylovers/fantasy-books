import styles from "./Button.module.css";

export default function Button({ text, color = "primary", type = "button", ...props }) {
  return (
    <button
      type={type}
      {...props}>
      <div className={`easeShadow ${styles.button} ${color === "secondary" ? styles.secondary : styles.primary}`}>{text}</div>
    </button>
  );
}
