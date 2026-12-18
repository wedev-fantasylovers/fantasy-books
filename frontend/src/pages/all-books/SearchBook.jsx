import { useState } from "react";
import { SearchIcon } from "../../components/icons/SearchIcon";
import styles from "./AllBooks.module.css";
import InputField from "../../components/input-field/InputField";
import z from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { useOutletContext } from "react-router";
import { fetchBooks, searchBooks } from "../../apiFacade";

const searchSchema = z.object({
  search: z.string(),
});

export default function SearchBook({ search, setSearch }) {
  const { setBooks } = useOutletContext();
  const [open, setOpen] = useState(false);
  const {
    register,
    handleSubmit,
    setError,
    formState: { errors },
  } = useForm({
    resolver: zodResolver(searchSchema),
    defaultValues: {
      search: "",
    },
  });
  const onSubmit = async ({ search }) => {
    const term = search.trim();

    if (!term) {
      setBooks((await fetchBooks()) ?? []);
      return;
    }

    try {
      const results = await searchBooks(term);
      if (results.length === 0) {
        setError("search", { message: "No books found" });
        return;
      }
      setBooks(results);
    } catch {
      setError("search", { message: "Something went wrong, please try again" });
    }
  };
  return (
    <>
      <div>
        {errors.search && <p>{errors.search.message}</p>}
        <div className={styles.searchcontainer}>
          {!open && (
            <button
              className={`${styles.icon} easeShadow`}
              onClick={() => {
                setOpen(!open);
                setSearch(!search);
              }}
            >
              <SearchIcon />
            </button>
          )}
          {open && (
            <form onSubmit={handleSubmit(onSubmit)} className={styles.searchfield}>
              <button
                type="button"
                className={`${styles.icon} easeShadow`}
                onClick={() => {
                  setOpen(!open);
                  setSearch(!search);
                }}
              >
                <SearchIcon />
              </button>

              <InputField variant="light" type="text" id="search" name="search" placeholder="Search for a book or author" {...register("search")} />
              <button type="submit" className={styles.button}>
                Search
              </button>
            </form>
          )}
        </div>
      </div>
    </>
  );
}
