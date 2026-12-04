import { pool } from "../db.js";

export async function getAllBooks() {
  const result = await pool.query(
    /*sql*/
    `SELECT book_id, title,
      description,
      series,
      publisher,
      page_count,
      audio_length,
      language,
      image,
      authors.firstname || ' ' || authors.lastname
      AS author
      FROM books
      INNER JOIN authors
      ON books.author_fk = authors.author_id`,
  );
  return result.rows;
}
export async function getSingelBook(id) {
  const result = await pool.query(
    /*sql*/ `SELECT book_id, title,
      description,
      series,
      publisher,
      page_count,
      audio_length,
      language,
      image,
      authors.firstname || ' ' || authors.lastname
      AS author
      FROM books
      INNER JOIN authors
      ON books.author_fk = authors.author_id WHERE books.book_id = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}
