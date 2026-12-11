import React from "react";
import styles from "./Button.module.css";

export default function Button({ path = "/", text, color = "primary" }) {
  return (
    <div className={`${styles.button} ${color === "secondary" ? styles.secondary : ""}`}>
      <a href={path}>{text}</a>
    </div>
  );
}
