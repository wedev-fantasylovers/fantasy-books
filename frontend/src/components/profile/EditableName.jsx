import { useState } from "react";
import { useForm } from "react-hook-form";
import { API_URL } from "../../apiFacade";
import InputField from "../input-field/InputField.jsx";
import styles from "./EditableName.module.css";
import buttonStyles from "../button/Button.module.css";

export default function EditableName({ user, setUser }) {
  const [isEditing, setIsEditing] = useState(false);
  const [error, setError] = useState(false);

  const {
    register,
    handleSubmit,
    reset,
    setError,
    formState: { errors, isSubmitting },
  } = useForm({
    defaultValues: { firstname: user.firstname, lastname: user.lastname },
  });

  const onSubmit = async (data) => {
    try {
      const response = await fetch(`${API_URL}/users/${user.user_id}`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(data),
      });
      if (!response.ok) throw new Error("Update failed");

      setUser({ ...user, ...data });
      setIsEditing(false);
    } catch (error) {
      setError("root", { message: "Could not save, please try again" });
    }
  };

  const cancel = () => {
    reset({ firstname: user.firstname, lastname: user.lastname });
    setIsEditing(false);
  };

  if (!isEditing) {
    return (
      <>
        <label
          html
          for="fullname">
          Full name
        </label>
        <button
          className={styles.editableField}
          type="button"
          id="fullname"
          onClick={() => setIsEditing(true)}>
          {user.firstname} {user.lastname}
        </button>
      </>
    );
  }

  return (
    <form
      className={styles.editForm}
      onSubmit={handleSubmit(onSubmit)}>
      {errors.root && <p>{errors.root.message}</p>}

      {errors.firstname && <p>{errors.firstname.message}</p>}

      <InputField
        autoFocus
        type="text"
        variant="dark"
        id="firstname"
        label="First name"
        {...register("firstname", { required: "First name is required" })}
      />

      {errors.lastname && <p>{errors.lastname.message}</p>}

      <InputField
        type="text"
        variant="dark"
        label="Last name"
        {...register("lastname", { required: "Last name is required" })}
      />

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
