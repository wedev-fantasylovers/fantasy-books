import express from "express";
import booksRouter from "./routes/books.router.js";
import errorHandler from "./errorhandling/errorhandler.js";
import usersRouter from "./routes/users.router.js";
import categoriesRouter from "./routes/categories.router.js";
import cors from "cors";
const app = express();
app.use(cors())

app.use(express.json());

const port = 3000;

app.get("/", (req, res) => {
  res.send("Hello, world!");
});

app.listen(port, () => {
  console.log(`Server running at http://localhost:${port}`);
});

app.use("/books/", booksRouter);
app.use("/users", usersRouter);
app.use("/categories", categoriesRouter);
app.use(errorHandler);
