import HTTPError from "../errorhandling/HTTPError.js";
import * as usersService from "../services/users.service.js";

export async function getUser(req, res) {
  const id = req.params.id;
  const user = await usersService.getUser(id);
  if (!user) throw new HTTPError(404, "This user does not exist");
  res.status(200).json(user);
}
