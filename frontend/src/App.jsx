import { Outlet } from "react-router";
import { useEffect, useState } from "react";
import { fetchUser, fetchBooks, fetchBookShelf } from "./apiFacade";
import "./App.css";
import Footer from "./components/footer/Footer";
import NavBar from "./components/navbar/NavBar";

function App() {
  const [user, setUser] = useState(null);
  const [bookshelf, setBookshelf] = useState(null);
  const [books, setBooks] = useState([]);

  useEffect(() => {
    async function loadData() {
      const userId = localStorage.getItem("userId");

      const bookData = await fetchBooks();
      setBooks(bookData ?? []);

      if (userId) {
        setUser(await fetchUser(userId));
        setBookshelf(await fetchBookShelf(userId));
      }
    }
    loadData();
  }, []);
  console.log(user, books, bookshelf);

  return (
    <>
      <NavBar />
      <main>
        <Outlet context={{ user, books, bookshelf }} />
      </main>
      <Footer />
    </>
  );
}

export default App;
