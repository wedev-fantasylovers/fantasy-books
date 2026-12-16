import { useRef, useState, useEffect } from "react";
import z from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { useOutletContext } from "react-router";
import { fetchBookshelf, fetchCurrentlyReading, fetchRead, fetchWantToRead } from "../../apiFacade";
import InputField from "../input-field/InputField";
import styles from "./SingleBook.module.css";

const bookSchema = z.object({
  bookshelf: z.enum(["currently_reading", "want_to_read", "read"], {
    error: "Please select a bookshelf",
  }),
});

export default function BookshelfAdd({ setAddedBook, id }) {
  const { user } = useOutletContext();
  const userId = user?.user_id;

  const [succes, setSucces] = useState(false);

  const {
    register,
    handleSubmit,
    setError,
    formState: { errors },
  } = useForm({
    resolver: zodResolver(bookSchema),
    defaultValues: {},
  });
  const onSubmit = async (data) => {
    try {
      if (data.bookshelf === "currently_reading") {
        try {
          const currentlyReading = await fetchCurrentlyReading(userId, id);
          if (!currentlyReading) {
            setError("bookshelf", { message: "Could not add book to Currently Reading." });
            return;
          }
        } catch (error) {
          setError("bookshelf", { message: "Could not add book to currently Reading." });
        }
      } else if (data.bookshelf === "want_to_read") {
        try {
          const wantToRead = await fetchWantToRead(userId, id);
          if (!wantToRead) {
            setError("bookshelf", { message: "Could not add book to Want To Read." });
            return;
          }
        } catch (error) {
          setError("bookshelf", { message: "Could not add book to want to Read." });
        }
      } else if (data.bookshelf === "read") {
        try {
          const read = await fetchRead(userId, id);
          if (!read) {
            setError("bookshelf", { message: "Failed to mark book as Read." });
            return;
          }
        } catch (error) {
          setError("bookshelf", { message: "Failed to mark book as Read." });
        }
      }
      setSucces(true);
      setAddedBook(false);
      fetchBookshelf();
    } catch (error) {
      setError("bookshelf", { message: "Could not update Bookshelf." });
      return;
    }
  };

  return (
    <>
      <h1>Add book to bookshelf</h1>
      <form
        className={styles.shelffrom}
        onSubmit={handleSubmit(onSubmit)}>
        <fieldset>
          <div className={styles.radio}>
            <InputField
              label="Currently reading"
              type="radio"
              id="currently_reading"
              name="bookshelf"
              value="currently_reading"
              {...register("bookshelf")}
            />
          </div>
          <div className={styles.radio}>
            <InputField
              label="Want to read"
              type="radio"
              id="want_to_read"
              name="bookshelf"
              value="want_to_read"
              {...register("bookshelf")}
            />
          </div>
          <div className={styles.radio}>
            <InputField
              label="Finished"
              type="radio"
              id="read"
              name="bookshelf"
              value="read"
              {...register("bookshelf")}
            />
          </div>
        </fieldset>
        {errors.bookshelf && <p>{errors.bookshelf.message}</p>}
        {succes && <p role="status">Book added to your bookshelf.</p>}
        <button
          type="submit"
          className={styles.button}>
          Add to bookshelf
        </button>
      </form>
      <button
        onClick={() => {
          setAddedBook(false);
        }}
        className={styles.button}>
        Back
      </button>
    </>
  );
}
