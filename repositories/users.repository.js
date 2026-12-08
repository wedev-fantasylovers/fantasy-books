import { pool } from "../db.js";

export async function getUser(id) {
  const result = await pool.query(
    /*sql*/ `SELECT user_id, username, firstname, lastname, user_created, books.title AS currently_reading 
                                          FROM users 
                                          LEFT JOIN books 
                                          ON users.currently_reading_id = books.book_id 
                                          WHERE users.user_id = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}

export async function createUser(user) {
  const result = await pool.query(
    /*sql*/ `INSERT INTO users (username, firstname, lastname, user_created)
                                          VALUES ($1, $2, $3, $4) RETURNING user_id;`,
    [user.username, user.firstname, user.lastname, user.user_created],
  );
  if (result.rowCount === 0) {
    return null;
  } else {
    return result.rows[0].user_id;
  }
}

export async function updateUser(changes, id) {
  const result = await pool.query(
    /*sql*/ `UPDATE users SET firstname = $1, lastname = $2 WHERE user_id = $3 RETURNING user_id`,
    [changes.firstname, changes.lastname, id],
  );

  return result.rows[0]?.user_id ?? null;
}
export async function deleteUser(id) {
  const client = await pool.connect();
  try {
    await client.query("BEGIN");
    await client.query(
      /*sql*/ `DELETE FROM user_favorites WHERE user_fk = $1`,
      [id],
    );
    await client.query(/*sql*/ `DELETE FROM users_read WHERE user_fk = $1`, [
      id,
    ]);
    await client.query(/*sql*/ `DELETE FROM reviews WHERE user_fk = $1`, [id]);
    const del = await client.query(
      /*sql*/ `DELETE FROM users WHERE user_id = $1`,
      [id],
    );
    await client.query("COMMIT");
    return del.rowCount > 0;
  } catch (err) {
    await client.query("ROLLBACK");
    throw err;
  } finally {
    client.release();
  }
}

export async function updateCurrentlyReading(bookId, userId) {
  const result = await pool.query(
    /*sql*/ `UPDATE users SET currently_reading_id = $1 WHERE user_id = $2 RETURNING *`,
    [bookId, userId],
  );
  return result.rows[0]?.currently_reading_id ?? null;
}

//USERS_READ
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

//USERS_FAVORITE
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

export async function addFavorite(userId, bookId) {
  const result = await pool.query(
    /*sql*/ `INSERT INTO user_favorites (user_id, book_id) VALUES ($1, $2) RETURNING user_id, book_id`,
    [userId, bookId],
  );
  return result.rows[0] ?? null;
}

export async function removeFavorite(userId, bookId) {
  const result = await pool.query(
    /*sql*/ `DELETE FROM user_favorites 
                                          WHERE user_id = $1 AND book_id = $2`,
    [userId, bookId],
  );
  return result.rowCount > 0;
}
