import InputField from "../../components/input-field/InputField";
import buttonStyles from "../../components/button/Button.module.css";
import z from "zod";
import { useForm } from "react-hook-form";
import { zodResolver } from "@hookform/resolvers/zod";
import { createUser } from "../../apiFacade";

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
    try {
      const newUser = await createUser(data);
      setIsLoggedIn(true);
      localStorage.setItem("userId", newUser.user_id);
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

          <InputField
            type="text"
            variant="dark"
            id="username"
            name="username"
            label="Username"
            {...register("username")}
          />
        </div>
        <div>
          {errors.firstname && <p>{errors.firstname.message}</p>}

          <InputField
            type="text"
            variant="dark"
            id="firstname"
            name="firstname"
            label="First name"
            {...register("firstname")}
          />
        </div>
        <div>
          {errors.lastname && <p>{errors.lastname.message}</p>}
          <InputField
            type="text"
            variant="dark"
            id="lastname"
            name="lastname"
            label="Last name"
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
