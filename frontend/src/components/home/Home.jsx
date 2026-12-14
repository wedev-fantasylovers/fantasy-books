import Button from "../button/Button.jsx";
import { useOutletContext } from "react-router";
import CategoryLabel from "../category-label/CategoryLabel.jsx";
import BookCard from "../book-card/BookCard.jsx";
import { MoonIcon } from "../icons/MoonIcon.jsx";
import styles from "./Home.module.css";

export default function Home() {
  const { user, books } = useOutletContext();
  console.log("This is user in the home.jsx", user);
  return (
    <>
      <div className={styles.heading}>
        <h1>Welcome back, {user?.firstname}</h1>
        <MoonIcon />
      </div>

      <Button
        text="Button primary"
        color="primary"
      />
      <Button
        text="Button secondary"
        color="secondary"
      />

      <section className="grid">
        {books?.map((book) => (
          <BookCard
            key={book.book_id}
            title={book.title}
            author={book.author}
          />
        ))}
      </section>
    </>
  );
}
