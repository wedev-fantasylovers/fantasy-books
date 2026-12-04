import * as booksRepository from "../repositories/books.repository.js";
import * as categoriesRepository from "../repositories/categories.repository.js";
import * as reviewsRepository from "../repositories/reviews.repository.js";

export async function getBook(id) {
  const book = await booksRepository.getSingleBook(id);
  if (!book) return null;

  const categories = await categoriesRepository.getBookCategory(id);
  const reviews = await reviewsRepository.getBookReview(id);
  return {
    ...book,
    categories: categories.map((category) => ({
      id: category.category_id,
      name: category.name,
    })),
    reviews: reviews.map((review) => ({
      id: review.review_id,
      user: review.user,
      description: review.description,
      rating: review.rating,
      date_created: review.date_created,
    })),
  };
}

export async function getAllBooks() {
  const books = await booksRepository.getAllBooks();
  const booksWithDetails = [];

  for (const book of books) {
    booksWithDetails.push(await getBook(book.book_id));
  }

  return booksWithDetails;
}
