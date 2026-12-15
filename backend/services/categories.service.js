import HTTPError from "../errorhandling/HTTPError.js";
import * as categoriesRepository from "../repositories/categories.repository.js";

export async function getAllCategories() {
  const categories = await categoriesRepository.getAllCategories();
  if (!categories) return null;

  return categories;
}

export async function getCategory(id) {
  const category = await categoriesRepository.getSingleCategory(id);
  if (!category) return null;

  return category;
}
export async function getCategoryBooks(id) {
  const category = await getCategory(id);
  if (!category) throw new HTTPError(404, "The category you´re trying to find does not exist");
  const categoryBooks = await categoriesRepository.getCategoryBooks(id);
  if (!categoryBooks) throw new HTTPError(404, "The category you´re trying to find does not have any books");
  return categoryBooks;
}
