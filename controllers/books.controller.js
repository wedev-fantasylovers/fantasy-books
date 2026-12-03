import * as booksRepository from "../repositories/books.repository.js";

export async function getAllBooks(req, res) {
  const allBooks = await booksRepository.getAllBooks();
  res.json(allBooks);
}
