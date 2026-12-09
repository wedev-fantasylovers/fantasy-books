export default class Review {
  review_id;
  book_id;
  rating;
  description;
  date_created;

  constructor(review_id, book_id, rating, description, date_created) {
    this.review_id = review_id;
    this.book_id = book_id;
    this.rating = rating;
    this.description = description;
    this.date_created = date_created;
  }
}
