import { useOutletContext } from "react-router";
import styles from "./BookList.module.css";
import BookCard from "../book-card/BookCard";
export default function BookList() {
  const { books } = useOutletContext();
  if (!books) return <p>Loading...</p>;

  return (
    <div className={styles.list}>
      {books?.map((book) => (
        <BookCard key={book.book_id} title={book.title} author={book.author} buttonPath={`/books/${book.book_id}`} />
      ))}
    </div>
  );
}
