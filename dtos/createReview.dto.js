import * as z from "zod";

const CreateReviewDto = z.object({
  description: z.string(),
  date_created: z.iso.date(),
  rating_fk: z.int(),
  book_fk: z.int(),
});
export default CreateReviewDto;
