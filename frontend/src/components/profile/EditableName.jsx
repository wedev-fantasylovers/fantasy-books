import { useState } from "react";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import z from "zod";
import { API_URL } from "../../apiFacade";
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

  const {
    register,
    handleSubmit,
    reset,
    setError,
    formState: { errors, isSubmitting },
  } = useForm({
    resolver: zodResolver(nameSchema),
    defaultValues: { firstname: user.firstname, lastname: user.lastname },
  });

  const onSubmit = async (data) => {
    try {
      const response = await fetch(`${API_URL}/users/${user.user_id}`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(data),
      });
      if (!response.ok) throw new Error("Update failed.");

      setUser({ ...user, ...data });
      setIsEditing(false);
      onEditingChange(false);
    } catch (error) {
      setError("root", { message: "Could not save, please try again." });
    }
    // Spørg Peter om "root"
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
                setIsEditing(true);
                onEditingChange(true);
              }}>
              {user.firstname} {user.lastname}
            </button>
          </div>
        </fieldset>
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
        <div className={styles.errorMsg}>
          {" "}
          <ErrorIcon /> <p>{errors.root.message}</p>{" "}
        </div>
      )}

      {errors.firstname && (
        <div className={styles.errorMsg}>
          {" "}
          <ErrorIcon />
          <p>{errors.firstname.message}</p>{" "}
        </div>
      )}

      {errors.lastname && (
        <div className={styles.errorMsg}>
          {" "}
          <ErrorIcon />
          <p>{errors.lastname.message}</p>{" "}
        </div>
      )}

      <button
        type="submit"
        disabled={isSubmitting}
        className={`${buttonStyles.button} ${buttonStyles.primary} easeShadow`}>
        Save
      </button>
      <button
        type="button"
        onClick={cancel}
        className={`${buttonStyles.button} ${buttonStyles.secondary} easeShadow`}>
        Cancel
      </button>
    </form>
  );
}
