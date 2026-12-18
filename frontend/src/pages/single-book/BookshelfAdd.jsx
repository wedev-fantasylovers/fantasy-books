import { useState } from "react";
import z from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { useOutletContext } from "react-router";
import { fetchBookshelf, fetchCurrentlyReading, fetchRead, fetchWantToRead } from "../../apiFacade";
import InputField from "../../components/input-field/InputField";
import styles from "./SingleBook.module.css";
import CtaButton from "../../components/button/CtaButton";
import NavButton from "../../components/button/NavButton";
import LeaveReview from "../../components/review/LeaveReview";
const bookSchema = z.object({
  bookshelf: z.enum(["currently_reading", "want_to_read", "read"], {
    error: "Please select a bookshelf",
  }),
});
const shelfToValue = {
  "Currently reading": "currently_reading",
  "Want to read": "want_to_read",
  Read: "read",
};

export default function BookshelfAdd({ setAddedBook, id, title, shelves }) {
  const { user, setBookshelf } = useOutletContext();
  const userId = user?.user_id;
  const [shelf, setShelf] = useState("");
  const [leaveReview, setLeaveReview] = useState(false);
  const [succes, setSucces] = useState(false);

  const {
    register,
    handleSubmit,
    setError,
    formState: { errors },
  } = useForm({
    resolver: zodResolver(bookSchema),
    defaultValues: { bookshelf: shelfToValue[shelves?.[0]] },
  });
  const onSubmit = async (data) => {
    try {
      if (data.bookshelf === "currently_reading") {
        try {
          const currentlyReading = await fetchCurrentlyReading(userId, id);
          setShelf("Currently reading");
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
          setShelf("Want to read");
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
          setShelf("Read");
          setLeaveReview(true);
          if (!read) {
            setError("bookshelf", { message: "Failed to mark book as Read." });
            setLeaveReview(false);
            return;
          }
        } catch (error) {
          setError("bookshelf", { message: "Failed to mark book as Read." });
        }
      }
      setSucces(true);
      setBookshelf(await fetchBookshelf(userId));
    } catch (error) {
      setError("bookshelf", { message: "Could not update Bookshelf." });
      return;
    }
  };

  return (
    <>
      {!succes && (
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
            <CtaButton
              type="submit"
              className={styles.button}
              text="Add book"
            />
          </form>
          <CtaButton
            onClick={() => {
              setAddedBook(false);
            }}
            className={styles.button}
            text="Back"
          />
        </>
      )}

      {succes && (
        <div>
          <p>{`${title} was added to your ${shelf}`}</p>
          {leaveReview && (
            <LeaveReview
              bookId={id}
              bookTitle={title}
            />
          )}
          {!leaveReview && (
            <>
              <CtaButton
                text="Close"
                popvertarget="popover"
                onClick={() => {
                  setAddedBook(false);
                }}
              />
              <NavButton
                text="Go to bookshelf"
                path="/book-shelf"
              />
            </>
          )}
        </div>
      )}
    </>
  );
}
