import { StrictMode, useState } from "react";
import { createRoot } from "react-dom/client";
import "./index.css";
import App from "./App.jsx";
import { BrowserRouter, Route, Routes, Navigate } from "react-router";
import NotFoundPage from "./components/not-found-page/NotFoundPage.jsx";
import Home from "./components/home/Home.jsx";
import Login from "./components/login/Login.jsx";
import Profile from "./components/profile/Profile.jsx";
import BookShelf from "./components/book-shelf/BookShelf.jsx";

function Root() {
  const [isLoggedIn, setIsLoggedIn] = useState(() => localStorage.getItem("userId") !== null);
  return (
    <BrowserRouter>
      <Routes>
        {isLoggedIn ? (
          <Route
            path="/"
            element={<App />}>
            <Route
              index
              element={<Home />}
            />
            <Route path="all-books" />
            <Route path="books/:id" />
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
