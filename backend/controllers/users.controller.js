import CreateUserDto from "../dtos/createUser.dto.js";
import UpdateUserDto from "../dtos/updateUser.dto.js";
import HTTPError from "../errorhandling/HTTPError.js";
import * as usersService from "../services/users.service.js";
import * as usersRepository from "../repositories/users.repository.js";
import CreateReviewDto from "../dtos/createReview.dto.js";
import * as reviewsRepository from "../repositories/reviews.repository.js";
import { getBook } from "../repositories/books.repository.js";

export async function getUser(req, res) {
  const id = req.params.id;
  const user = await usersService.getUser(id);
  if (!user) throw new HTTPError(404, "This user does not exist");
  res.status(200).json(user);
}

export async function getUsesrSearch(req, res) {
  const searchQuery = req.query.search;
  const user = await usersRepository.getUsesrSearch(searchQuery);
  if (!user) throw new HTTPError(404, "This user does not exist");
  res.status(200).json(user);
}

export async function createUser(req, res) {
  const data = req.body;
  const user = CreateUserDto.parse(data);
  const newUser = await usersService.createUser(user);
  res.status(201).json(newUser);
}

export async function updateUser(req, res) {
  const id = req.params.id;
  const data = req.body;
  const findUser = await usersService.getUser(id);
  if (!findUser) throw new HTTPError(404, "The user you´re trying to update does not exist");

  const updatedUserData = UpdateUserDto.parse(data);
  const updatedUser = await usersService.updateUser(id, updatedUserData);
  res.status(200).json(updatedUser);
}

export async function deleteUser(req, res) {
  const id = req.params.id;
  const findUser = await usersRepository.getUser(id);
  if (!findUser) throw new HTTPError(404, "The user you´re trying to delete does not exist");

  const deleted = await usersService.deleteUser(id);
  if (!deleted) throw new HTTPError(500, "There was an unexpected server error deleting the user");

  res.sendStatus(204);
}

// BOOKSHELF *******************************************

export async function getBookshelf(req, res) {
  const id = req.params.id;
  const bookshelf = await usersService.getBookshelf(id);
  if (!bookshelf) throw new HTTPError(404, "This bookshelf does not exit");
  res.status(200).json(bookshelf);
}

export async function updateCurrentlyReading(req, res) {
  const bookId = req.params.bookId === "null" ? null : Number(req.params.bookId);
  const userId = Number(req.params.userId);

  const findUser = await usersService.getUser(userId);
  if (!findUser) throw new HTTPError(404, "The user does not exist");

  if (bookId !== null) {
    const findBook = await getBook(bookId);
    if (!findBook) throw new HTTPError(404, "The book you're trying to add does not exist");
  }

  const updated = await usersService.updateCurrentlyReading(bookId, userId);
  if (!updated) throw new HTTPError(500, "Could not update currently reading");
  res.status(200).json(updated);
}

//  REVIEWS ************************************

export async function createReview(req, res) {
  const userId = req.params.id;
  const data = req.body;
  const reviewData = CreateReviewDto.parse(data);
  const review = { ...reviewData, user_id: userId };
  const newReview = await usersService.createReview(review);
  if (!newReview) throw new HTTPError(500, "There was an unexpected server error while creating the review");
  res.status(201).json(newReview);
}

export async function deleteReview(req, res) {
  const { userId, reviewId } = req.params;
  const findUser = await usersService.getUser(userId);
  const findReview = await reviewsRepository.getReview(reviewId);
  if (!findUser) throw new HTTPError(404, "The user does not exist");
  if (!findReview) throw new HTTPError(404, "The review you´re trying to delete does not exist");
  const deleted = await reviewsRepository.deleteReview(userId, reviewId);

  if (!deleted) throw new HTTPError(500, "There was an unexpected server error when trying to delete this review");
  res.sendStatus(204);
}

// FAVORITES ***************************************

export async function addFavorite(req, res) {
  const bookId = Number(req.params.bookId);
  const userId = Number(req.params.userId);
  const findUser = await usersService.getUser(userId);
  const findBook = await getBook(bookId);
  if (!findUser) throw new HTTPError(404, "The user does not exist");
  if (!findBook) throw new HTTPError(404, "The book yore trying to add does not exist");

  const newFavorite = await usersService.addFavorite(userId, bookId);
  if (!newFavorite) throw new HTTPError(500, "There was an unexpected server error when trying to add this book");
  res.status(201).json(newFavorite);
}

export async function removeFavorite(req, res) {
  const bookId = Number(req.params.bookId);
  const userId = Number(req.params.userId);
  const findUser = await usersService.getUser(userId);
  const findBook = await getBook(bookId);
  if (!findUser) throw new HTTPError(404, "The user does not exist");
  if (!findBook) throw new HTTPError(404, "The book yore trying to add does not exist");
  const deleted = await usersRepository.removeFavorite(userId, bookId);
  if (!deleted) throw new HTTPError(500, "There was an unexpected server error when trying to remove this book");
  res.sendStatus(204);
}

// READ ********************************

export async function addRead(req, res) {
  const bookId = Number(req.params.bookId);
  const userId = Number(req.params.userId);
  const finishDate = req.body.finish_date;
  const findUser = await usersService.getUser(userId);
  const findBook = await getBook(bookId);
  if (!findUser) throw new HTTPError(404, "The user does not exist");
  if (!findBook) throw new HTTPError(404, "The book yore trying to add does not exist");

  const newRead = await usersService.addRead(userId, bookId, finishDate);
  if (!newRead) throw new HTTPError(500, "There was an unexpected server error when trying to add this book");
  res.status(201).json(newRead);
}

export async function removeRead(req, res) {
  const bookId = Number(req.params.bookId);
  const userId = Number(req.params.userId);
  const findUser = await usersService.getUser(userId);
  const findBook = await getBook(bookId);
  if (!findUser) throw new HTTPError(404, "The user does not exist");
  if (!findBook) throw new HTTPError(404, "The book yore trying to add does not exist");
  const deleted = await usersRepository.removeRead(userId, bookId);
  if (!deleted) throw new HTTPError(500, "There was an unexpected server error when trying to remove this book");
  res.sendStatus(204);
}
