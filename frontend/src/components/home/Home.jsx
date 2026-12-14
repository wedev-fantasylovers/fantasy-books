import Button from "../button/Button.jsx";
import { useOutletContext } from "react-router";
import CategoryLabel from "../category-label/CategoryLabel.jsx";
import BookCard from "../book-card/BookCard.jsx";
export default function Home() {
  const { user, books, categories } = useOutletContext();
  console.log("This is user in the home.jsx", user);
  return (
    <>
      <h1>Home</h1>

      <div>
        <h2>Welcome back {user?.firstname}</h2>
      </div>
      <Button
        text="Button primary"
        color="primary"
      />
      <Button
        text="Button secondary"
        color="secondary"
      />

      {/* <section>
        {categories?.map((category) => (
          <CategoryLabel
            key={category.category_id}
            name={category.name}
          />
        ))}
      </section> */}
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
