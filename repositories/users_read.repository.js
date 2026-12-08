import { pool } from "../db.js";

export async function getUsersRead(id) {
  const result = await pool.query(
    /*sql*/ `SELECT user_id, books.title AS book, finish_date FROM users_read
INNER JOIN books ON users_read.book_id = books.book_id WHERE users_read.user_id = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows;
  }
}
