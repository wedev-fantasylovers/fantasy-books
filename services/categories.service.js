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
