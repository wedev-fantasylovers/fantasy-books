import { pool } from "../db.js";

export async function getAllCategories() {
  const result = await pool.query(
    /*sql*/
    `SELECT * FROM categories`,
  );
  return result.rows;
}
export async function getSingleCategory(id) {
  const result = await pool.query(/*sql*/ `SELECT * FROM categories WHERE category_id = $1`, [id]);
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}

export async function getBookCategory(id) {
  const result = await pool.query(
    /*sql*/ `SELECT categories.category_id, categories.name
FROM book_categories
JOIN categories ON categories.category_id = book_categories.category_id
WHERE book_categories.book_id = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows;
  }
}

export async function getCategoryBooks(id) {
  const result = await pool.query(
    /*sql*/ `SELECT books.book_id,
                    books.title,
                    authors.firstname || ' ' || authors.lastname AS author,
                    categories.name AS category
             FROM book_categories
             INNER JOIN categories ON categories.category_id = book_categories.category_id
             INNER JOIN books ON books.book_id = book_categories.book_id
             INNER JOIN authors ON authors.author_id = books.author_id
             WHERE book_categories.category_id = $1
             ORDER BY books.title`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows;
  }
}
