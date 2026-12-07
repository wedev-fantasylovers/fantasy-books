import { pool } from "../db.js";

export async function getUser(id) {
  const result = await pool.query(
    /*sql*/ `SELECT user_id, username, firstname, lastname, user_created, books.title AS currently_reading 
                                          FROM users 
                                          LEFT JOIN books 
                                          ON users.currently_reading_fk = books.book_id 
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
