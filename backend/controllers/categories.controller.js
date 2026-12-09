import HTTPError from "../errorhandling/HTTPError.js";
import * as categoriesService from "../services/categories.service.js";

export async function getAllCategories(req, res) {
  const allCategories = await categoriesService.getAllCategories();
  res.status(200).json(allCategories);
}
export async function getCategory(req, res) {
  const id = req.params.id;
  const category = await categoriesService.getCategory(id);
  if (!category) throw new HTTPError(404, "This category does not exist");
  res.status(200).json(category);
}
