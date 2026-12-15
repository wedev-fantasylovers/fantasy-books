import BooksQueryDto from "../dtos/booksQuery.dto.js";
import HTTPError from "../errorhandling/HTTPError.js";
import * as booksService from "../services/books.service.js";
import * as categoryService from "../services/categories.service.js";

export async function getAllBooks(req, res) {
  const { limit, offset, sortBy, sortDir, searchAuthor, searchTitle } = BooksQueryDto.parse(req.query);

  if (searchAuthor) {
    const books = await booksService.searchBookAuthors(searchAuthor);
    return res.status(200).json(books);
  }
  if (searchTitle) {
    const books = await booksService.searchBookTitles(searchTitle);
    return res.status(200).json(books);
  }
  const allBooks = await booksService.getAllBooks(limit, offset, sortBy, sortDir);
  res.status(200).json(allBooks);
}
export async function getBook(req, res) {
  const id = req.params.id;
  const book = await booksService.getBook(id);
  if (!book) throw new HTTPError(404, "This book does not exist");
  res.status(200).json(book);
}
export async function getCategoryBooks(req, res) {
  const id = req.params.id;
  const books = await categoryService.getCategoryBooks(id);
  if (!books) throw new HTTPError(404, "This book does not exist");
  res.status(200).json(books);
}
