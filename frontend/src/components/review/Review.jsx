import styles from "./Review.module.css";

export default function Review({ user, description, dateCreated }) {
  return (
    <div className={styles.reviewContent}>
      <h2>{user}</h2>
      <p>{description}</p>
    </div>
  );
}
