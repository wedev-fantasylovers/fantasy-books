import CtaButton from "../button/CtaButton";
import NavButton from "../button/NavButton";
import StarRatingInput from "../rating/StarRatingInput";
import styles from "./LeaveReview.module.css";
import z, { success } from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { useOutletContext } from "react-router";
import { useState } from "react";
import { createReview, fetchBookshelf } from "../../apiFacade";

const reviewSchema = z.object({
  rating: z.coerce.number({ error: "Choose a star rating" }).min(1, "Choose a star rating").max(5),
  description: z.string().min(5, "The review must have more that 5 characters").max(500, "The review cannot have more than 500 characters"),
});
export default function LeaveReview({ bookId, bookTitle }) {
  const { user, setBookshelf } = useOutletContext();
  const userId = user?.user_id;
  const [succesReview, setSuccesReview] = useState(false);
  const currentDate = new Date().toISOString().slice(0, 10);

  const {
    register,
    handleSubmit,
    watch,
    setError,
    formState: { errors },
  } = useForm({ resolver: zodResolver(reviewSchema), defaultValues: { description: "" } });
  const onSubmit = async (data) => {
    try {
      const reviewData = {
        description: data.description,
        date_created: currentDate,
        book_id: Number(bookId),
        rating_id: data.rating,
      };
      const review = await createReview(userId, reviewData);
      setSuccesReview(true);
      console.log(reviewData);
      setBookshelf(await fetchBookshelf(userId));
      if (!review) {
        setError("Could not create review");
        return;
      }
    } catch (error) {
      setError({ message: "Could not create review" });
      return;
    }
  };
  return (
    <>
      {!succesReview && (
        <div>
          <p>{`Leave a review for ${bookTitle}`}</p>
          <form onSubmit={handleSubmit(onSubmit)}>
            {errors.rating && <p>{errors.rating.message}</p>}
            <StarRatingInput registration={register("rating")} value={watch("rating")} />
            <label htmlFor="review-text">Leave review</label>
            {errors.description && <p>{errors.description.message}</p>}
            <textarea id="review-text" rows={5} {...register("description")}></textarea>
            <CtaButton type="submit" text="Add review" />
          </form>
          <NavButton text="Close" />
        </div>
      )}
      {succesReview && (
        <div>
          <p>{`Thank you so much for leaving a review for ${bookTitle}`} </p>
          <NavButton text="Go to bookshelf" path="/book-shelf" />
        </div>
      )}
    </>
  );
}
