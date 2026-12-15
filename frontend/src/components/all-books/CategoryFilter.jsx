import { fetchCategoryBooks } from "../../apiFacade";
import CategoryLabel from "../category-label/CategoryLabel";
import { useOutletContext } from "react-router";
export default function CategoryFilter({ categories }) {
  const { setBooks } = useOutletContext();
  return (
    <div>
      {categories.map((category) => (
        <button
          key={category.category_id}
          type="button"
          onClick={async () => {
            const books = await fetchCategoryBooks(category.category_id);
            setBooks(books ?? []);
          }}
        >
          <CategoryLabel name={category.name} />
        </button>
      ))}
    </div>
  );
}
