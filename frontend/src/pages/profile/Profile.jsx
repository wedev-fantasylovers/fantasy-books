import { useOutletContext } from "react-router";
import { useState } from "react";
import { useForm } from "react-hook-form";
import { deleteUser } from "../../apiFacade.js";
import BoxContainer from "../../components/ui/BoxContainer.jsx";
import FormatDate from "../../components/utils/formatDate.jsx";
import EditableName from "./EditableName.jsx";
import CtaButton from "../../components/button/CtaButton";
import PopOver from "../../components/ui/popover/PopOver.jsx";
import styles from "./Profile.module.css";

export default function Profile() {
  const { user, setUser, setIsLoggedIn } = useOutletContext();

  const handleLogout = () => {
    localStorage.removeItem("userId");
    setIsLoggedIn(false);
  };

  const {
    handleSubmit,
    setError,
    formState: { errors },
  } = useForm();

  const deleteAccount = async () => {
    const deleted = await deleteUser(user.user_id);

    if (!deleted) {
      setError("root", { message: "Could not delete your account. Please try again." });
      return;
    }

    localStorage.removeItem("userId");
    setIsLoggedIn(false);
  };

  const [isEditingName, setIsEditingName] = useState(false);

  return (
    user && (
      <section>
        <div className="heading">
          <h1>@{user.username}</h1>
          <p>Fantasy lover since {FormatDate(user.user_created)}</p>
        </div>

        <div className={styles.userDetails}>
          <div className="deco-frame"></div>
          <h2>Your details</h2>
          <div className={styles.editUserForm}>
            <EditableName
              user={user}
              setUser={setUser}
              onEditingChange={setIsEditingName}
            />
          </div>
          <div className={styles.btnGroup}>
            {!isEditingName && (
              <CtaButton
                text="Log out"
                color="primary"
                onClick={handleLogout}
              />
            )}
            {!isEditingName && (
              <>
                <CtaButton
                  text="Delete account"
                  color="secondary"
                  popoverTarget="delete-account-confirm"
                />
                <PopOver id="delete-account-confirm">
                  <h2>Delete account</h2>
                  <p>This will permanently delete your account and all its data. There is no going back.</p>

                  {errors.root && <p role="alert">{errors.root.message}</p>}

                  <form onSubmit={handleSubmit(deleteAccount)}>
                    <div className={styles.btnGroup}>
                      <CtaButton
                        text="Cancel"
                        color="secondary"
                        type="button"
                        popoverTarget="delete-account-confirm"
                        popoverTargetAction="hide"
                      />
                      <CtaButton
                        text={"Confirm deletion"}
                        type="submit"
                      />
                    </div>
                  </form>
                </PopOver>
              </>
            )}
          </div>
        </div>
      </section>
    )
  );
}
