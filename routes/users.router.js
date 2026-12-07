import express from "express";
import * as usersController from "../controllers/users.controller.js";

const usersRouter = express.Router();

usersRouter.get("/:id", usersController.getUser);
usersRouter.post("/", usersController.createUser);
usersRouter.patch("/:id", usersController.updateUser);
usersRouter.delete("/:id", usersController.deleteUser);
usersRouter.post("/:id/reviews", usersController.createReview);
usersRouter.delete("/:userId/reviews/:reviewId", usersController.deleteReview);
usersRouter.post("/:userId/favorites/:bookId", usersController.createFavorite);
usersRouter.delete("/:userId/favorites/:bookId", usersController.deleteFavorite);
export default usersRouter;
