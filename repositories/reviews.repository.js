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
    /*sql*/ `SELECT * FROM reviews WHERE book_fk = $1`,
    [id],
  );
  if (result.rows === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}
