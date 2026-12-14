import InputField from "../input-field/InputField";
import buttonStyles from "../button/Button.module.css";
import z from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import styles from "./LoginForm.module.css";
const userSchema = z.object({
  username: z.string().min(3, "Username must contain at least 3 characters"),
  firstname: z.string(),
  lastname: z.string(),
  user_created: z.iso.date(),
});
export default function SignUpForm({ setIsLoggedIn }) {
  const {
    register,
    handleSubmit,
    formState: { errors },
  } = useForm({
    resolver: zodResolver(userSchema),
    defaultValues: {
      username: "",
      firstname: "",
      lastname: "",
      user_created: new Date().toISOString().slice(0, 10),
    },
  });
  const onSubmit = async (data) => {
    console.log(data);
    try {
      const response = await fetch("http://localhost:3000/users", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(data),
      });
      const newUserId = await response.json();
      setIsLoggedIn(true);
      localStorage.setItem("userId", newUserId.user_id);
      if (!response.ok) {
        throw new Error("Could not create user");
      }
    } catch (error) {
      console.error("Error creating user:", error);
    }
  };
  return (
    <div>
      <h1>Create user</h1>
      <form
        method="POST"
        onSubmit={handleSubmit(onSubmit)}>
        <div>
          {errors.username && <p>{errors.username.message}</p>}
          <p>Username</p>
          <InputField
            type="text"
            variant="dark"
            id="username"
            name="username"
            {...register("username")}
          />
        </div>
        <div>
          {errors.firstname && <p>{errors.firstname.message}</p>}
          <p>First name</p>
          <InputField
            type="text"
            variant="dark"
            id="firstname"
            name="firstname"
            {...register("firstname")}
          />
        </div>
        <div>
          {errors.lastname && <p>{errors.lastname.message}</p>}
          <p>Last name</p>
          <InputField
            type="text"
            variant="dark"
            id="lastname"
            name="lastname"
            {...register("lastname")}
          />
        </div>
        <button
          type="submit"
          className={buttonStyles.button}>
          Create user
        </button>
      </form>
    </div>
  );
}
