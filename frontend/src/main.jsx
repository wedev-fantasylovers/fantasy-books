import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import "./index.css";
import App from "./App.jsx";
import { BrowserRouter, Route, Routes } from "react-router";
import NotFoundPage from "./components/not-found-page/NotFoundPage.jsx";

import Home from "./components/home/Home.jsx";

createRoot(document.getElementById("root")).render(
  <StrictMode>
    <BrowserRouter>
      <Routes>
        <Route
          path="/"
          element={<App />}>
          <Route
            index
            element={<Home />}
          />
          <Route path="/login" />
          <Route path="/all-books" />
          <Route path="/books/:id" />
          <Route path="/book-shelf" />
          <Route path="/profile" />
        </Route>
        <Route
          path="*"
          element={<NotFoundPage />}
        />
      </Routes>
    </BrowserRouter>
  </StrictMode>,
);
