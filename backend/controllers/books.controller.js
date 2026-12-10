import HTTPError from "../errorhandling/HTTPError.js";
import * as booksService from "../services/books.service.js";

console.log(HTTPError);

export async function getAllBooks(req, res) {
  const allBooks = await booksService.getAllBooks();
  res.status(200).json(allBooks);
}
export async function getBook(req, res) {
  const id = req.params.id;
  const book = await booksService.getBook(id);
  if (!book) throw new HTTPError(404, "This book does not exist");
  res.status(200).json(book);
}
