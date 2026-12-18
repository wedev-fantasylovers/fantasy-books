import { useState } from "react";
import { fetchBooks, fetchCategoryBooks } from "../../apiFacade";
import CategoryLabel from "../../components/category-label/CategoryLabel";
import { useOutletContext } from "react-router";
import styles from "./CategoryFilter.module.css";

export default function CategoryFilter({ categories }) {
  const { setBooks } = useOutletContext();
  const [selectedId, setSelectedId] = useState(null);
  const [open, setOpen] = useState(false);

  async function handleSelect(categoryId) {
    setSelectedId(categoryId);
    const books = await fetchCategoryBooks(categoryId);
    setBooks(books ?? []);
  }
  async function handleShowAll() {
    setSelectedId(null);
    const books = await fetchBooks();
    setBooks(books ?? []);
  }

  return (
    <div className={styles.category}>
      <button
        onClick={() => {
          setOpen(!open);
        }}
        className={styles.button}
      >
        Find a book from a category
      </button>

      {open && (
        <div className={styles.container}>
          <CategoryLabel name="Alle" checked={selectedId === null} onChange={handleShowAll} />
          {categories.map((category) => (
            <CategoryLabel key={category.category_id} name={category.name} checked={selectedId === category.category_id} onChange={() => handleSelect(category.category_id)} />
          ))}
        </div>
      )}
    </div>
  );
}
