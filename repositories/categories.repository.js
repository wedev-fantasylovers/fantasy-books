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
  if (result.rows === 0) {
    return null;
  } else {
    return result.rows[0];
  }
}
