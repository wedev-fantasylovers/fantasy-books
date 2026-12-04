export default class User {
  user_id;
  username;
  firstname;
  lastname;
  user_created;
  currently_reading;
  read_books = [];
  want_to_read = [];
  reviews = [];

  constructor(
    user_id,
    username,
    firstname,
    lastname,
    user_created,
    currently_reading,
    read_books,
    want_to_read,
    reviews,
  ) {
    this.user_id = user_id;
    this.username = username;
    this.firstname = firstname;
    this.lastname = lastname;
    this.user_created = user_created;
    this.currently_reading = currently_reading;
    this.read_books = read_books;
    this.want_to_read = want_to_read;
    this.reviews = reviews;
  }
}
