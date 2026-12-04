import { pool } from "../db.js";

export async function getUser(id) {
  const result = await pool.query(
    /*sql*/ `SELECT user_id, username, firstname, lastname, books.title AS currently_reading FROM users INNER JOIN books ON users.currently_reading_fk = books.book_id WHERE users.user_id = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}
