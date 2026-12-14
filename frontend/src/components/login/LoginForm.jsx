import InputField from "../input-field/InputField";
import buttonStyles from "../button/Button.module.css";
import z from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import styles from "./LoginForm.module.css";
const userSchema = z.object({
  username: z.string().min(3, "Username must have at least 3 letters"),
});
export default function LoginForm({ setIsLoggedIn }) {
  const {
    register,
    handleSubmit,
    formState: { errors },
  } = useForm({
    resolver: zodResolver(userSchema),
    defaultValues: {
      username: "",
    },
  });
  const onSubmit = async (data) => {
    console.log(data);
    try {
      const response = await fetch(`http://localhost:3000/users/?search=${username}`, {
        method: "GET",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(data),
      });
      const userId = await response.json();
      setIsLoggedIn(true);
      localStorage.setItem("userId", userId.user_id);
      if (!response.ok) {
        throw new Error("Could not log in");
      }
    } catch (error) {
      console.error("Error logging in user:", error);
    }
  };
  return (
    <div>
      <h1>Log in</h1>
      <form onSubmit={handleSubmit(onSubmit)}>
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

        <button
          type="submit"
          className={buttonStyles.button}>
          Enter
        </button>
      </form>
    </div>
  );
}
