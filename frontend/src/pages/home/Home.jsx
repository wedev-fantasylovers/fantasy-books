import Button from "../../components/button/Button.jsx";
import { useOutletContext } from "react-router";
import BookCard from "../../components/book-card/BookCard.jsx";
import styles from "./Home.module.css";

export default function Home() {
  const { user, books } = useOutletContext();

  return (
    <>
      <div className="deco-frame"></div>
      <section>
        <div className="heading">
          <h1>Welcome back, {user?.firstname}</h1>
        </div>

        <Button
          text="Button primary"
          color="primary"
        />
        <Button
          text="Button secondary"
          color="secondary"
        />

        <div className="grid">
          {books?.map((book) => (
            <BookCard
              key={book.book_id}
              title={book.title}
              author={book.author}
              buttonPath={`/books/${book.book_id}`}
            />
          ))}
        </div>
      </section>
    </>
  );
}
