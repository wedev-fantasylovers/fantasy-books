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
    currentlyReading: currentlyReading ? { bookId: currentlyReading.book_id, title: currentlyReading.book_title, author: currentlyReading.author } : null,
    readBooks: (readBooks ?? []).map((book) => ({
      bookId: book.book_id,
      title: book.book,
      author: book.author,
    })),

    favorites: (userFavorites ?? []).map((book) => ({
      bookId: book.book_id,
      title: book.book,
      author: book.author,
    })),

    reviews: (reviews ?? []).map((review) => ({
      id: review.review_id,
      bookTitle: review.title,
      bookId: review.book_id,
      description: review.description,
      rating: review.rating,
      dateCreated: review.date_created,
    })),
  };
}
export async function createUser(user) {
  const newId = await usersRepository.createUser(user);
  if (!newId) return null;

  await usersRepository.createBookshelf(newId);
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
  await usersRepository.removeBookshelf(id);
  return usersRepository.deleteUser(id);
}

// BOOKSHELF *********************

export async function createReview(review) {
  const newReviewId = await reviewsRepository.createReview(review);
  if (!newReviewId) return null;
  return newReviewId;
}

export async function addFavorite(userId, bookId) {
  const currentlyBook = await usersRepository.getCurrentlyReading(userId);
  const readBooks = await usersRepository.getUsersRead(userId);
  if ((readBooks ?? []).some((book) => book?.book_id === bookId)) {
    await usersRepository.removeRead(userId, bookId);
  }
  if (currentlyBook?.book_id === bookId) {
    await usersRepository.updateCurrentlyReading(null, userId);
  }
  const favorites = await usersRepository.getUserFavorites(userId);
  if (favorites.length > 10) throw new HTTPError(409, "You can only have 10 books in your bookshelf");
  const newFavoriteId = await usersRepository.addFavorite(userId, bookId);
  if (!newFavoriteId) return null;

  return newFavoriteId;
}

export async function updateCurrentlyReading(bookId, userId) {
  if (bookId === null) {
    const removedFor = await usersRepository.removeCurrentlyReading(userId);
    return removedFor ? true : null;
  }
  const favoritBooks = await usersRepository.getUserFavorites(userId);
  const readBooks = await usersRepository.getUsersRead(userId);
  if ((favoritBooks ?? []).some((book) => book?.book_id === bookId)) {
    await usersRepository.removeFavorite(userId, bookId);
  }
  if ((readBooks ?? []).some((book) => book?.book_id === bookId)) {
    await usersRepository.removeRead(userId, bookId);
  }

  const updated = await usersRepository.updateCurrentlyReading(bookId, userId);
  if (!updated) return null;
  const updatedBook = await booksRepository.getBook(updated);
  return updatedBook.title;
}

export async function addRead(userId, bookId, finishDate) {
  const currentlyBook = await usersRepository.getCurrentlyReading(userId);
  const favoritBooks = await usersRepository.getUserFavorites(userId);
  if ((favoritBooks ?? []).some((book) => book?.book_id === bookId)) {
    await usersRepository.removeFavorite(userId, bookId);
  }
  if (currentlyBook?.book_id === bookId) {
    await usersRepository.updateCurrentlyReading(null, userId);
  }
  const newReadId = await usersRepository.addRead(userId, bookId, finishDate);
  if (!newReadId) return null;

  return newReadId;
}
