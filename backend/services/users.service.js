import * as usersRepository from "../repositories/users.repository.js";
import * as reviewsRepository from "../repositories/reviews.repository.js";
import * as booksRepository from "../repositories/books.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";
export async function getUser(id) {
  const user = await usersRepository.getUser(id);
  if (!user) return null;
  return user;
}
export async function getBookshelf(id) {
  const user = await usersRepository.getUser(id);
  if (!user) return null;
  const currentlyReading = await usersRepository.getCurrentlyReading(id);
  const userFavorites = await usersRepository.getUserFavorites(id);
  const readBooks = await usersRepository.getUsersRead(id);
  const reviews = await reviewsRepository.getUserReview(id);

  return {
    currentlyReading: currentlyReading ? { bookId: currentlyReading.book_id, bookTitle: currentlyReading.book_title } : null,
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
      dateCreated: review.date_created,
    })),
  };
}
export async function createUser(user) {
  const newId = await usersRepository.createUser(user);
  if (!newId) return null;
  return getUser(newId);
}

export async function updateUser(id, updatedUserData) {
  const updateResult = await usersRepository.updateUser(updatedUserData, id);
  if (!updateResult) return null;

  return getUser(id);
}

export async function deleteUser(id) {
  await usersRepository.removeAllFavorites(id);
  await usersRepository.removeAllRead(id);
  await reviewsRepository.deleteAllReviews(id);
  return usersRepository.deleteUser(id);
}

export async function createReview(review) {
  const newReviewId = await reviewsRepository.createReview(review);
  if (!newReviewId) return null;
  return newReviewId;
}

export async function addFavorite(userId, bookId) {
  const newFavoriteId = await usersRepository.addFavorite(userId, bookId);
  if (!newFavoriteId) return null;
  const favorites = await usersRepository.getUserFavorites(userId);
  if (favorites.length > 10) throw new HTTPError(403, "You can only have 10 books in your bookshelf");
  return newFavoriteId;
}

export async function updateCurrentlyReading(bookId, userId) {
  const findBook = await booksRepository.getBook(bookId);
  if (!findBook) throw new HTTPError(404, "The book your trying to add does not exist");
  const updated = await usersRepository.updateCurrentlyReading(bookId, userId);
  if (!updated) return null;
  const updatedBook = await booksRepository.getBook(updated);
  return updatedBook.title;
}
