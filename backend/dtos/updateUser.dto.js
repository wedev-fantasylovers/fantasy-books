import * as z from "zod";

const UpdateUserDto = z.object({
  firstname: z.string(),
  lastname: z.string(),
});
export default UpdateUserDto;
