import CreateUserDto from "../dtos/createUser.dto.js";
import UpdateUserDto from "../dtos/updateUser.dto.js";
import HTTPError from "../errorhandling/HTTPError.js";
import * as usersService from "../services/users.service.js";
import * as usersRepository from "../repositories/users.repository.js";
import CreateReviewDto from "../dtos/createReview.dto.js";
import * as reviewsRepository from "../repositories/reviews.repository.js";

export async function getUser(req, res) {
  const id = req.params.id;
  const user = await usersService.getUser(id);
  if (!user) throw new HTTPError(404, "This user does not exist");
  res.status(200).json(user);
}

export async function createUser(req, res) {
  const data = req.body;
  const user = CreateUserDto.parse(data);
  const newUser = await usersService.createUser(user);
  if (!newUser) throw new HTTPError(500, "There was a problem creating your user");
  res.status(201).json(newUser);
}

export async function updateUser(req, res) {
  const id = req.params.id;
  const data = req.body;
  const updatedUserData = UpdateUserDto.parse(data);

  const updatedUser = await usersService.updateUser(id, updatedUserData);
  if (!updatedUser) throw new HTTPError(404, "The user you're trying to update doe not exist");

  res.status(200).json(updatedUser);
}

export async function deleteUser(req, res) {
  const id = req.params.id;
  const findUser = await usersRepository.getUser(id);
  if (!findUser) throw new HTTPError(404, "The user you´re trying to delete does not exist");

  const deleted = await usersService.deleteUser(id);
  if (!deleted) throw new HTTPError(500, "There was a problem deleting the user");

  res.sendStatus(204);
}

// BOOKSHELF *******************************************

export async function getBookshelf(req, res) {
  const id = req.params.id;
  const bookshelf = await usersService.getBookshelf(id);
  if (!bookshelf) throw new HTTPError(404, "this bookshelf does not exit");
  res.status(200).json(bookshelf);
}

export async function updateCurrentlyReading(req, res) {
  const { userId, bookId } = req.params;
  const updated = await usersService.updateCurrentlyReading(bookId, userId);
  if (!updated) throw new HTTPError(404, "This book doesn't exist");
  res.status(200).json(updated);
}

//  REVIEWS ************************************

export async function createReview(req, res) {
  const userId = req.params.id;
  const data = req.body;
  const reviewData = CreateReviewDto.parse(data);
  const review = { ...reviewData, user_id: userId };
  const newReview = await usersService.createReview(review);
  if (!newReview) throw new HTTPError(500, "There was a problem creating the review");
  res.status(201).json(newReview);
}

export async function deleteReview(req, res) {
  const { userId, reviewId } = req.params;
  const deleted = await reviewsRepository.deleteReview(userId, reviewId);

  if (!deleted) throw new HTTPError(404, "This review doesn't exist");
  res.sendStatus(204);
}

// FAVORITES ***************************************

export async function addFavorite(req, res) {
  const { userId, bookId } = req.params;
  const newFavorite = await usersService.addFavorite(userId, bookId);

  if (!newFavorite) throw new HTTPError(404, "This book does not exist");
  res.status(201).json(newFavorite);
}

export async function removeFavorite(req, res) {
  const { userId, bookId } = req.params;
  const deleted = await usersRepository.removeFavorite(userId, bookId);
  if (!deleted) throw new HTTPError(404, "This book doesn't exist");
  res.sendStatus(204);
}
