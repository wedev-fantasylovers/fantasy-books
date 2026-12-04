import { pool } from "../db.js";

export async function getAllCategories() {
  const result = await pool.query(
    /*sql*/
    `SELECT * FROM categories`,
  );
  return result.rows;
}
export async function getSingleCategory(id) {
  const result = await pool.query(
    /*sql*/ `SELECT * FROM categories WHERE category_id = $1`,
    [id],
  );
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
JOIN categories ON categories.category_id = book_categories.category_fk
WHERE book_categories.book_fk = $1`,
    [id],
  );
  if (result.rows.length === 0) {
    return null;
  } else {
    return result.rows;
  }
}
