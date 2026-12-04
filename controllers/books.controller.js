import HTTPError from "../errorhandling/HTTPError.js";
import * as booksService from "../services/books.service.js";
import * as booksRepository from "../repositories/books.repository.js";

console.log(HTTPError);

export async function getAllBooks(req, res) {
  const allBooks = await booksService.getAllBooks();
  res.json(allBooks);
}
export async function getSingelBook(req, res) {
  const id = req.params.id;
  const book = await booksService.getBook(id);
  if (!book) throw new HTTPError(404, "This book does not exist");
  res.status(200).json(book);
}
