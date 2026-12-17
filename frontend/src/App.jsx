import { Outlet } from "react-router";
import { useEffect, useState } from "react";
import { fetchUser, fetchBooks, fetchSingleBook, fetchBookshelf, fetchCategories } from "./apiFacade";
import "./App.css";
import Footer from "./components/footer/Footer";
import NavBar from "./components/navbar/NavBar";
import NavBack from "./components/ui/NavBack";

function App({ setIsLoggedIn }) {
  const [user, setUser] = useState(null);
  const [bookshelf, setBookshelf] = useState(null);
  const [books, setBooks] = useState([]);
  const [categories, setCategories] = useState([]);

  useEffect(() => {
    async function loadData() {
      const userId = localStorage.getItem("userId");

      const bookData = await fetchBooks();
      setBooks(bookData ?? []);

      if (userId) {
        setUser(await fetchUser(userId));
        setBookshelf(await fetchBookshelf(userId));
      }

      const categories = await fetchCategories();
      setCategories(categories ?? []);
    }
    loadData();
  }, []);

  return (
    <>
      <NavBar setIsLoggedIn={setIsLoggedIn} />

      <main>
        <NavBack />
        <Outlet context={{ user, setUser, books, bookshelf, categories, setBooks, setBookshelf, setIsLoggedIn }} />
      </main>
      <Footer />
    </>
  );
}

export default App;
