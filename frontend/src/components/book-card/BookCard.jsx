import { useId } from "react";
import styles from "./BookCard.module.css";
import CtaButton from "../button/CtaButton";
import NavButton from "../button/NavButton";
import PopOver from "../ui/pop-over/PopOver";

export default function BookCard({ title, author, buttonText = "Read More", buttonPath = "/", bookshelf = false, shelfType, onRemove, ...props }) {
  const popoverId = useId();
  const shelfLabels = {
    currentlyReading: "currently reading",
    wantToRead: "want to read",
    read: "read",
  };

  return (
    <div className={styles.bookcard}>
      {bookshelf && (
        <>
          <CtaButton
            text="Remove from bookshelf"
            popoverTarget={popoverId}
          />
          <PopOver id={popoverId}>
            <h2>Remove from bookshelf</h2>
            <p>
              Are you sure you want to remove “{title}” from your bookshelf? {shelfType === "read" && <> This action will also delete your review of the book.</>}
            </p>
            <div className={styles.popoverBtnGroup}>
              <CtaButton
                text="Cancel"
                color="secondary"
                popoverTarget={popoverId}
                popoverTargetAction="hide"
              />
              <CtaButton
                text="Confirm removal"
                popoverTarget={popoverId}
                popoverTargetAction="hide"
                onClick={onRemove}
              />
            </div>
          </PopOver>
        </>
      )}

      <div className={styles.image}></div>
      <div className={styles.textbox}>
        <h3>{title}</h3>
        <p>{author}</p>
        <NavButton
          text={buttonText}
          path={buttonPath}
        />
      </div>
    </div>
  );
}
