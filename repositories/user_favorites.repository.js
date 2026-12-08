import { pool } from "../db.js";

export async function getUserFavorites(id) {
  const result = await pool.query(
    /*sql*/ `SELECT user_id, books.title AS book FROM user_favorites
INNER JOIN books ON user_favorites.book_id = books.book_id WHERE user_favorites.user_id = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows;
  }
}

// vil vi hellere have book_title (og evt. book_id) frem for user_fk og book_fk i JSON???

export async function createFavorite(userId, bookId) {
  const result = await pool.query(/*sql*/ `INSERT INTO user_favorites (user_id, book_id) VALUES ($1, $2) RETURNING user_id, book_id`, [userId, bookId]);
  return result.rows[0] ?? null;
}

export async function deleteFavorite(userId, bookId) {
  const result = await pool.query(
    /*sql*/ `DELETE FROM user_favorites 
                                          WHERE user_id = $1 AND book_id = $2`,
    [userId, bookId],
  );
  return result.rowCount > 0;
}
