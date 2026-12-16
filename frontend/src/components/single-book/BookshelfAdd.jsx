import styles from "./SingleBook.module.css";
import z from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { useOutletContext } from "react-router";
import { fetchCurrentlyReading, fetchRead, fetchWantToRead } from "../../apiFacade";

const bookSchema = z.object({
  bookshelf: z.enum(["currently_reading", "want_to_read", "read"], {
    error: "Choose a bookshelf",
  }),
});

export default function BookshelfAdd({ setAddBook, id }) {
  const { user } = useOutletContext();

  const userId = user?.user_id;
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
          if (!currentlyReading) setError("bookshelf", { message: "Could not add book to currently reading" });
        } catch (error) {
          setError("bookshelf", { message: "Could not add book to currently reading" });
        }
      } else if (data.bookshelf === "want_to_read") {
        try {
          const wantToRead = await fetchWantToRead(userId, id);
          if (!wantToRead) setError("bookshelf", { message: "Could not add book to currently reading" });
        } catch (error) {
          setError("bookshelf", { message: "Could not add book to want to read" });
        }
      } else if (data.bookshelf === "read") {
        try {
          const read = await fetchRead(userId, id);
          if (!read) setError("bookshelf", { message: "Could not add book to currently reading" });
        } catch (error) {
          setError("bookshelf", { message: "Could not add book to read" });
        }
      }
    } catch (error) {
      setError("bookshelf", { message: "Could not update bookshelf" });
    }
  };
  return (
    <>
      <h1>Add book to bookshelf</h1>
      <form className={styles.shelffrom} onSubmit={handleSubmit(onSubmit)}>
        {errors.bookshelf && <p>{errors.bookshelf.message}</p>}
        {!errors.bookshelf && <p>Add the book to one of your shelfs</p>}
        <div className={styles.radio}>
          <input type="radio" name="bookshelf" id="currently_reading" value="currently_reading" {...register("bookshelf")} />
          <label htmlFor="currently_reading">Currently reading</label>
        </div>
        <div className={styles.radio}>
          <input type="radio" name="bookshelf" id="want_to_read" value="want_to_read" {...register("bookshelf")} />
          <label htmlFor="want_to_read">Want to read</label>
        </div>
        <div className={styles.radio}>
          <input type="radio" name="bookshelf" id="read" value="read" {...register("bookshelf")} />
          <label htmlFor="read">Read</label>
        </div>
        <button type="submit" className={styles.button}>
          Add to bookshelf
        </button>
      </form>
      <button
        onClick={() => {
          setAddBook(false);
        }}
        className={styles.button}
      >
        Back
      </button>
    </>
  );
}
