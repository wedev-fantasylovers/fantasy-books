import CreateUserDto from "../dtos/createUser.dto.js";
import HTTPError from "../errorhandling/HTTPError.js";
import * as usersService from "../services/users.service.js";
import * as usersRepository from "../repositories/users.repository.js";

export async function getUser(req, res) {
  const id = req.params.id;
  const user = await usersService.getUser(id);
  if (!user) throw new HTTPError(404, "This user does not exist");
  res.status(200).json(user);
}

export async function createUser(req, res) {
  const data = req.body;
  const user = CreateUserDto.parse(data);
  const newUser = await usersService.createUser(user);
  if (!newUser) throw new HTTPError(500, "There was a problem creating your user");
  res.status(201).json(newUser);
}

export async function deleteUser(req, res) {
  const id = req.params.id;
  const deleted = await usersRepository.deleteUser(id);
  if (!deleted) throw new HTTPError(404, "There was a problem deleting the user");

  res.sendStatus(204);
}
