import React from "react";
import styles from "./Button.module.css";

export default function Button({ path = "/", text, color = "primary" }) {
  return (
    <a href={path}>
      <div className={`easeShadow ${styles.button} ${color === "secondary" ? styles.secondary : ""}`}>{text}</div>
    </a>
  );
}
