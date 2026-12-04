import { pool } from "../db.js";

export async function getUserFavorites(id) {
  const result = await pool.query(
    /*sql*/ `SELECT user_favorite_id, user_fk, books.title AS book FROM user_favorites
INNER JOIN books ON user_favorites.book_fk = books.book_id WHERE user_favorites.user_fk = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows;
  }
}
