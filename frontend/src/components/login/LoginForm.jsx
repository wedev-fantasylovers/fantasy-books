import InputField from "../input-field/InputField";
import buttonStyles from "../button/Button.module.css";
import z from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";

const userSchema = z.object({
  username: z.string().min(1, "Please enter a username"),
});
export default function LoginForm({ setIsLoggedIn }) {
  const {
    register,
    handleSubmit,
    setError,
    formState: { errors },
  } = useForm({
    resolver: zodResolver(userSchema),
    defaultValues: {
      username: "",
    },
  });
  const onSubmit = async ({ username }) => {
    try {
      const response = await fetch(`http://localhost:3000/users/?search=${username}`);
      if (response.status === 404) {
        setError("username", { message: "This username does not exist" });
        return;
      }
      if (!response.ok) {
        throw new Error("Request failed");
      }
      const result = await response.json();
      const user = result.find((u) => u?.username === username);

      if (!user) {
        setError("username", { message: "This username does not exist" });
        return;
      }

      localStorage.setItem("userId", user.user_id);
      setIsLoggedIn(true);
    } catch (error) {
      setError("username", { message: "Could not log in, please try again" });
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
            label="Username"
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
