import { pool } from "../db.js";

export async function getUser(id) {
  const result = await pool.query(/*sql*/ `SELECT * FROM users WHERE user_id = $1`, [id]);
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}
export async function getUsesrSearch(searchQuery) {
  const result = await pool.query(
    /*sql*/ `SELECT user_id, username, firstname, lastname
             FROM users
             WHERE username LIKE $1`,
    [`${searchQuery}`],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows;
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

export async function updateUser(updatedUserData, id) {
  const result = await pool.query(/*sql*/ `UPDATE users SET firstname = $1, lastname = $2 WHERE user_id = $3 RETURNING user_id`, [
    updatedUserData.firstname,
    updatedUserData.lastname,
    id,
  ]);

  return result.rows[0]?.user_id ?? null;
}
export async function deleteUser(id) {
  const del = await pool.query(/*sql*/ `DELETE FROM users WHERE user_id = $1`, [id]);
  if (del.rowCount > 0) {
    return true;
  }
  return false;
}

// BOOKSHELF **************************

export async function createBookshelf(userId) {
  await pool.query(/*sql*/ `INSERT INTO users_bookshelf (user_id) VALUES ($1)`, [userId]);
}

export async function removeBookshelf(userId) {
  await pool.query(`DELETE FROM users_bookshelf WHERE user_id = $1`, [userId]);
}

// CURRENTLY READING *******************

export async function getCurrentlyReading(id) {
  const result = await pool.query(
    /*sql*/ `SELECT currently_reading_id AS book_id, books.title AS book_title, authors.firstname || ' ' || authors.lastname AS author FROM users_bookshelf
            INNER JOIN books ON users_bookshelf.currently_reading_id = books.book_id 
            INNER JOIN authors ON books.author_id = authors.author_id
            WHERE user_id = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}

export async function updateCurrentlyReading(bookId, userId) {
  const result = await pool.query(/*sql*/ `UPDATE users_bookshelf SET currently_reading_id = $1 WHERE user_id = $2 RETURNING *`, [bookId, userId]);

  return result.rows[0].currently_reading_id;
}
export async function removeCurrentlyReading(userId) {
  const result = await pool.query(/*sql*/ `UPDATE users_bookshelf SET currently_reading_id = NULL WHERE user_id = $1`, [userId]);
  return result.rowCount > 0;
}

//USERS_READ ***************************

export async function getUsersRead(id) {
  const result = await pool.query(
    /*sql*/ `SELECT users_read.user_id,
       users_read.book_id,
       books.title AS book,
       authors.firstname || ' ' || authors.lastname AS author,
       users_read.finish_date
FROM users_read
INNER JOIN books ON users_read.book_id = books.book_id
INNER JOIN authors ON books.author_id = authors.author_id
WHERE users_read.user_id = $1;`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows;
  }
}

export async function addRead(userId, bookId, finishDate) {
  const result = await pool.query(/*sql*/ `INSERT INTO users_read (user_id, book_id, finish_date) VALUES ($1, $2, $3) RETURNING user_id, book_id`, [
    userId,
    bookId,
    finishDate,
  ]);
  return result.rows[0] ?? null;
}

export async function removeRead(userId, bookId) {
  const result = await pool.query(
    /*sql*/ `DELETE FROM users_read 
                                          WHERE user_id = $1 AND book_id = $2`,
    [userId, bookId],
  );
  return result.rowCount > 0;
}

export async function removeAllRead(id) {
  const result = await pool.query(
    /*sql*/ `DELETE FROM users_read 
                                          WHERE user_id = $1`,
    [id],
  );
  return result.rowCount > 0;
}

//USER FAVORITES ***********************************
export async function getUserFavorites(id) {
  const result = await pool.query(
    /*sql*/ `SELECT user_favorites.user_id, user_favorites.book_id, books.title AS book,  authors.firstname || ' ' || authors.lastname AS author FROM user_favorites
            INNER JOIN books ON user_favorites.book_id = books.book_id 
            INNER JOIN authors ON books.author_id = authors.author_id
            WHERE user_favorites.user_id = $1`,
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
  const result = await pool.query(/*sql*/ `INSERT INTO user_favorites (user_id, book_id) VALUES ($1, $2) RETURNING user_id, book_id`, [userId, bookId]);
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
export async function removeAllFavorites(id) {
  const result = await pool.query(
    /*sql*/ `DELETE FROM user_favorites 
                                          WHERE user_id = $1`,
    [id],
  );
  return result.rowCount > 0;
}
