import * as z from "zod";

const CreateUserDto = z.object({
  username: z.string(),
  firstname: z.string(),
  lastname: z.string(),
  user_created: z.iso.date(),
});
export default CreateUserDto;
