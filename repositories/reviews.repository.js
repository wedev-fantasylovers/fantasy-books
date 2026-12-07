import { pool } from "../db.js";

export async function getAllReviews() {
  const result = await pool.query(
    /*sql*/
    `SELECT * FROM reviews`,
  );
  return result.rows;
}

export async function getUserReview(id) {
  const result = await pool.query(
    /*sql*/ `SELECT reviews.review_id, reviews.description, reviews.date_created, reviews.user_fk, ratings.rating as rating, books.title as book FROM reviews
            inner join books 
            on reviews.book_fk = books.book_id
            inner join ratings
            on reviews.rating_fk = ratings.rating_id 
            WHERE reviews.user_fk = $1`,
    [id],
  );
  if (result.rows === 0) {
    return null;
  } else {
    return result.rows;
  }
}

export async function getBookReview(id) {
  const result = await pool.query(
    /*sql*/ `SELECT review_id, description, date_created, users.username as user, ratings.rating as rating, book_fk FROM reviews
              inner join users
              on reviews.user_fk = users.user_id
              inner join ratings 
              on reviews.rating_fk = ratings.rating_id
              WHERE reviews.book_fk = $1`,
    [id],
  );
  if (result.rows === 0) {
    return null;
  } else {
    return result.rows;
  }
}

export async function createReview(review) {
  const result = await pool.query(
    /*sql*/ `INSERT INTO reviews (description, date_created, user_fk, rating_fk, book_fk)
              VALUES ($1, $2, $3, $4, $5) RETURNING user_fk`,
    [review.description, review.date_created, review.user_fk, review.rating_fk, review.book_fk],
  );
  if (result.rowCount === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}
export async function deleteReview(userId, reviewId) {
  const result = await pool.query(
    /*sql*/ `DELETE FROM reviews WHERE user_fk=$1 AND review_id = $2`,
    [userId, reviewId],
  );
  return result.rowCount > 0;
}
