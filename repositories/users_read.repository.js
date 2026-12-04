import { pool } from "../db.js";

export async function getUsersRead(id) {
  const result = await pool.query(
    /*sql*/ `SELECT user_read_id, user_fk, books.title AS book, finish_date FROM users_read
INNER JOIN books ON users_read.book_fk = books.book_id WHERE users_read.user_fk = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows;
  }
}
