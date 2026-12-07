import * as usersRepository from "../repositories/users.repository.js";
import * as userFavoritesRepository from "../repositories/user_favorites.repository.js";
import * as usersReadRepository from "../repositories/users_read.repository.js";
import * as reviewsRepository from "../repositories/reviews.repository.js";

export async function getUser(id) {
  const user = await usersRepository.getUser(id);
  if (!user) return null;
  const userFavorites = await userFavoritesRepository.getUserFavorites(id);
  const readBooks = await usersReadRepository.getUsersRead(id);
  const reviews = await reviewsRepository.getUserReview(id);

  return {
    ...user,
    readBooks: (readBooks ?? []).map((book) => ({
      id: book.user_read_id,
      title: book.book,
    })),

    favorites: (userFavorites ?? []).map((book) => ({
      id: book.user_favorite_id,
      title: book.book,
    })),

    reviews: (reviews ?? []).map((review) => ({
      id: review.review_id,
      book: review.book,
      description: review.description,
      rating: review.rating,
      date_created: review.date_created,
    })),
  };
}

export async function createUser(user) {
  const newId = await usersRepository.createUser(user);
  if (!newId) return null;
  return getUser(newId);
}

export async function updateUser(id, changes) {
  const updateResult = await usersRepository.updateUser(changes, id);
  if (!updateResult) return null;

  return getUser(id);
}

export async function createReview(review) {
  const newReviewId = await reviewsRepository.createReview(review);
  if (!newReviewId) return null;
  return newReviewId;
}

export async function createFavorite(userId, bookId) {
  const newFavoriteId = await userFavoritesRepository.createFavorite(userId, bookId);
  if (!newFavoriteId) return null;
  return newFavoriteId;
}
