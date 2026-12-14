import * as z from "zod";

const BooksQueryDto = z.strictObject({
  limit: z.coerce.number().int().min(1).max(100).optional(),
  offset: z.coerce.number().int().min(0).optional(),
  sortBy: z.enum(["title", "author", "page_count", "series", "publisher"]).optional(),
  sortDir: z.enum(["asc", "desc", "ASC", "DESC"]).optional(),
  searchAuthor: z.string().min(1).optional(),
  searchTitle: z.string().min(1).optional(),
});
export default BooksQueryDto;
