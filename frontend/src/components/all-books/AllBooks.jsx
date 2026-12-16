import BookList from "./BookList";
import { useOutletContext } from "react-router";
import styles from "./AllBooks.module.css";
import SearchBook from "./SearchBook";
import PageNav from "./PageNav";
import { useState } from "react";
import CategoryFilter from "./CategoryFilter";
export default function AllBooks() {
  const { user, books, categories } = useOutletContext();
  if (!user || !books || !categories) return <p>Loading...</p>;
  const [search, setSearch] = useState(false);
  return (
    <section>
      <div className={styles.info}>
        <h1>{`Find your next edventure @${user.username}`}</h1>
        <p>We have a selection of hundrets of books with everything from thrilling adventure to jaw dropping romance. Have a look!!!</p>
      </div>
      <SearchBook search={search} setSearch={setSearch} />
      <CategoryFilter categories={categories} />
      <BookList />
      <PageNav search={search} />
    </section>
  );
}
