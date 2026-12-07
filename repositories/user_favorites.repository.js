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

// vil vi hellere have book_title (og evt. book_id) frem for user_fk og book_fk i JSON???

export async function createFavorite(userId, bookId) {
  const result = await pool.query(
    /*sql*/ `INSERT INTO user_favorites (user_fk, book_fk) VALUES ($1, $2) RETURNING user_favorite_id, user_fk, book_fk`,
    [userId, bookId],
  );
  return result.rows[0] ?? null;
}

export async function deleteFavorite(userId, bookId) {
  const result = await pool.query(
    /*sql*/ `DELETE FROM user_favorites 
                                          WHERE user_fk = $1 AND book_fk = $2`,
    [userId, bookId],
  );
  return result.rowCount > 0;
}
