import { pool } from "../db.js";

export async function getAllBooks(limit = "12", offset = "0", sortBy = "author", sortDir = "ASC") {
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
      ON books.author_id = authors.author_id
      ORDER BY ${sortBy} ${sortDir}
      LIMIT ${limit}
      OFFSET ${offset} `,
  );
  return result.rows;
}
export async function searchBookAuthors(searchQuery) {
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
      ON books.author_id = authors.author_id
      WHERE authors.firstname || ' ' || authors.lastname ILIKE $1`,
    [`%${searchQuery}%`],
  );
  return result.rows;
}
export async function searchBookTitles(searchQuery) {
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
      ON books.author_id = authors.author_id
      WHERE books.title ILIKE $1`,
    [`%${searchQuery}%`],
  );
  return result.rows;
}
export async function getBook(id) {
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
      ON books.author_id = authors.author_id WHERE books.book_id = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}
