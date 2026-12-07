import * as z from "zod";

const CreateFavoriteDto = z.object({
  review_id: z.int(),
  book_id: z.int(),
  title: z.string(),
});
export default CreateFavoriteDto;
