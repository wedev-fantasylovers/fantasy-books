import express from "express";
import * as usersController from "../controllers/users.controller.js";

const usersRouter = express.Router();

usersRouter.get("/:id", usersController.getUser);
usersRouter.post("/", usersController.createUser);
usersRouter.patch("/:id", usersController.updateUser);
usersRouter.delete("/:userId/reviews/:reviewId", usersController.deleteReview);
export default usersRouter;
