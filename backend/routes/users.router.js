import express from "express";
import * as usersController from "../controllers/users.controller.js";

const usersRouter = express.Router();

usersRouter.get("/:id", usersController.getUser);
usersRouter.get("/", usersController.getUsesrSearch);
usersRouter.post("/", usersController.createUser);
usersRouter.patch("/:id", usersController.updateUser);
usersRouter.delete("/:id", usersController.deleteUser);
usersRouter.post("/:id/reviews", usersController.createReview);
usersRouter.delete("/:userId/reviews/:reviewId", usersController.deleteReview);
usersRouter.put("/:userId/favorites/:bookId", usersController.addFavorite);
usersRouter.delete("/:userId/favorites/:bookId", usersController.removeFavorite);
usersRouter.patch("/:userId/currently-reading/:bookId", usersController.updateCurrentlyReading);
usersRouter.post("/:userId/read/:bookId", usersController.addRead);
usersRouter.delete("/:userId/read/:bookId", usersController.removeRead);
usersRouter.get("/:id/bookshelf", usersController.getBookshelf);

export default usersRouter;
