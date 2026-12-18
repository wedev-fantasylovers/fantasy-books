import { useState } from "react";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import z from "zod";
import { API_URL } from "../../apiFacade";
import { updateUser } from "../../apiFacade";
import InputField from "../input-field/InputField.jsx";
import styles from "./EditableName.module.css";
import buttonStyles from "../button/Button.module.css";
import { ErrorIcon } from "../icons/ErrorIcon.jsx";

const nameSchema = z.object({
  firstname: z
    .string()
    .trim()
    .min(1, "Please enter a first name")
    .regex(/^[\p{L}\s'-]+$/u, "Your name must only contain alphabetic characters."),

  lastname: z
    .string()
    .trim()
    .min(1, "Please enter a last name")
    .regex(/^[\p{L}\s'-]+$/u, "Your name must only contain alphabetic characters."),
});

export default function EditableName({ user, setUser, onEditingChange }) {
  const [isEditing, setIsEditing] = useState(false);
  const [successMessage, setSuccessMessage] = useState("");

  const {
    register,
    handleSubmit,
    reset,
    setError,
    formState: { errors },
  } = useForm({
    resolver: zodResolver(nameSchema),
    defaultValues: { firstname: user.firstname, lastname: user.lastname },
  });

  const onSubmit = async (data) => {
    try {
      const updatedUser = await updateUser(user.user_id, data);

      setUser(updatedUser);
      setSuccessMessage("Your name was updated successfully.");
      setIsEditing(false);
      onEditingChange(false);
    } catch {
      setError("root", { message: "Could not save, please try again." });
    }
  };

  const cancel = () => {
    reset({ firstname: user.firstname, lastname: user.lastname });
    setIsEditing(false);
    onEditingChange(false);
  };

  if (!isEditing) {
    return (
      <>
        <fieldset>
          <div>
            <label htmlFor="fullname">Full name</label>
            <button
              className={styles.editableField}
              type="button"
              id="fullname"
              onClick={() => {
                setSuccessMessage("");
                setIsEditing(true);
                onEditingChange(true);
              }}>
              {user.firstname} {user.lastname}
            </button>
          </div>
        </fieldset>
        {successMessage && (
          <p
            className={styles.statusMsg}
            role="status">
            {successMessage}
          </p>
        )}
      </>
    );
  }

  return (
    <form
      className={styles.editForm}
      onSubmit={handleSubmit(onSubmit)}>
      <fieldset className={styles.nameFieldset}>
        <InputField
          autoFocus
          type="text"
          variant="dark"
          id="firstname"
          label="First name"
          {...register("firstname")}
        />

        <InputField
          type="text"
          variant="dark"
          id="lastname"
          label="Last name"
          {...register("lastname")}
        />
      </fieldset>

      {errors.root && (
        <div className={styles.statusMsg}>
          {" "}
          <ErrorIcon /> <p>{errors.root.message}</p>{" "}
        </div>
      )}

      {errors.firstname && (
        <div className={styles.statusMsg}>
          {" "}
          <ErrorIcon />
          <p>{errors.firstname.message}</p>{" "}
        </div>
      )}

      {errors.lastname && (
        <div className={styles.statusMsg}>
          {" "}
          <ErrorIcon />
          <p>{errors.lastname.message}</p>{" "}
        </div>
      )}
      <div className={styles.btnGroup}>
        <button
          type="button"
          onClick={cancel}
          className={`${buttonStyles.button} ${buttonStyles.secondary} easeShadow`}>
          Cancel
        </button>
        <button
          type="submit"
          className={`${buttonStyles.button} ${buttonStyles.primary} easeShadow`}>
          Save
        </button>
      </div>
    </form>
  );
}
