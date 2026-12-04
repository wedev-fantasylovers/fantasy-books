import express from "express";
import * as booksController from "../controllers/books.controller.js";

const booksRouter = express.Router();

booksRouter.get("/", booksController.getAllBooks);
booksRouter.get("/:id", booksController.getSingelBook);
export default booksRouter;
