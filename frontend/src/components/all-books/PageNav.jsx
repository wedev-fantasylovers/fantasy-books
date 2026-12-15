import styles from "./AllBooks.module.css";
import { useEffect, useState } from "react";
import { useOutletContext } from "react-router";
import { fetchBooks } from "../../apiFacade";
const PAGE_SIZE = 15;
export default function PageNav({ search }) {
  const { setBooks } = useOutletContext();
  const [offset, setOffset] = useState(0);
  const [isLastPage, setIsLastPage] = useState(false);
  useEffect(() => {
    async function loadPage() {
      try {
        const books = await fetchBooks(PAGE_SIZE, offset);
        setBooks(books);
        setIsLastPage(books.length < PAGE_SIZE);
      } catch (error) {
        console.error(error);
      }
    }
    loadPage();
  }, [offset, setBooks]);

  if (search) return null;

  return (
    <div className={styles.nav}>
      <button className={`${styles.button} ${offset === 0 ? styles.hide : ""}`} type="button" disabled={offset === 0} onClick={() => setOffset(offset - PAGE_SIZE)}>
        Previous page
      </button>
      <p>Page {offset / PAGE_SIZE + 1}</p>
      <button className={styles.button} type="button" disabled={isLastPage} onClick={() => setOffset(offset + PAGE_SIZE)}>
        Next page
      </button>
    </div>
  );
}
