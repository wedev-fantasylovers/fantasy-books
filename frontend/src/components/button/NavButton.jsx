import styles from "./Button.module.css";
import { Link } from "react-router";

export default function Button({ path = "/", text, color = "primary" }) {
  return (
    <Link to={path}>
      <div className={`easeShadow ${styles.button} ${color === "secondary" ? styles.secondary : styles.primary}`}>{text}</div>
    </Link>
  );
}
