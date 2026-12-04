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
    /*sql*/ `SELECT * FROM reviews WHERE user_fk = $1`,
    [id],
  );
  if (result.rows === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}

export async function getBookReview(id) {
  const result = await pool.query(
    /*sql*/ `SELECT review_id, description, date_created, users.username as user, ratings.rating as rating, book_fk FROM reviews
inner join users on reviews.user_fk = users.user_id
inner join ratings on reviews.rating_fk = ratings.rating_id WHERE reviews.book_fk = $1`,
    [id],
  );
  if (result.rows === 0) {
    return null;
  } else {
    return result.rows;
  }
}
