import * as z from "zod";

const CreateReviewDto = z.object({
  description: z.string(),
  date_created: z.iso.date(),
  rating_id: z.int(),
  book_id: z.int(),
});
export default CreateReviewDto;
