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
    /*sql*/ `SELECT reviews.review_id, reviews.description, reviews.date_created, reviews.user_id, ratings.rating as rating, books.title, books.book_id FROM reviews
            inner join books 
            on reviews.book_id = books.book_id
            inner join ratings
            on reviews.rating_id = ratings.rating_id 
            WHERE reviews.user_id = $1`,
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
    /*sql*/ `SELECT review_id, description, date_created, users.username as user, ratings.rating as rating, book_id FROM reviews
              inner join users
              on reviews.user_id = users.user_id
              inner join ratings 
              on reviews.rating_id = ratings.rating_id
              WHERE reviews.book_id = $1`,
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
    /*sql*/ `INSERT INTO reviews (description, date_created, user_id, rating_id, book_id)
              VALUES ($1, $2, $3, $4, $5) RETURNING user_id`,
    [review.description, review.date_created, review.user_id, review.rating_id, review.book_id],
  );
  if (result.rowCount === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}
export async function deleteReview(userId, reviewId) {
  const result = await pool.query(/*sql*/ `DELETE FROM reviews WHERE user_id=$1 AND review_id = $2`, [userId, reviewId]);
  return result.rowCount > 0;
}
export async function deleteAllReviews(id) {
  const result = await pool.query(/*sql*/ `DELETE FROM reviews WHERE user_id = $1`, [id]);
  return result.rowCount > 0;
}

export async function getReview(id) {
  const result = await pool.query(/*sql*/ `SELECT * from reviews WHERE review_id = $1`, [id]);
  if (result.rows === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}
