import { StrictMode, useState } from "react";
import { createRoot } from "react-dom/client";
import "./index.css";
import App from "./App.jsx";
import { BrowserRouter, Route, Routes, Navigate } from "react-router";
import NotFoundPage from "./pages/not-found-page/NotFoundPage.jsx";
import Home from "./pages/home/Home.jsx";
import Login from "./pages/login/Login.jsx";
import Profile from "./pages/profile/Profile.jsx";
import BookShelf from "./pages/book-shelf/BookShelf.jsx";
import AllBooks from "./pages/all-books/AllBooks.jsx";
import SingleBook from "./pages/single-book/SingleBook.jsx";

function Root() {
  const [isLoggedIn, setIsLoggedIn] = useState(() => localStorage.getItem("userId") !== null);
  return (
    <BrowserRouter>
      <Routes>
        {isLoggedIn ? (
          <Route
            path="/"
            element={<App setIsLoggedIn={setIsLoggedIn} />}>
            <Route
              index
              element={<Home />}
            />
            <Route
              path="all-books"
              element={<AllBooks />}
            />
            <Route
              path="books/:id"
              element={<SingleBook />}
            />
            <Route
              path="profile"
              element={<Profile />}
            />
            <Route
              path="book-shelf"
              element={<BookShelf />}
            />
            <Route
              path="login"
              element={
                <Navigate
                  to="/"
                  replace
                />
              }
            />
          </Route>
        ) : (
          <>
            <Route
              path="/login"
              element={<Login setIsLoggedIn={setIsLoggedIn} />}
            />
            <Route
              path="*"
              element={
                <Navigate
                  to="/login"
                  replace
                />
              }
            />
          </>
        )}

        {isLoggedIn && (
          <Route
            path="*"
            element={<NotFoundPage />}
          />
        )}
      </Routes>
    </BrowserRouter>
  );
}

createRoot(document.getElementById("root")).render(
  <StrictMode>
    <Root />
  </StrictMode>,
);
