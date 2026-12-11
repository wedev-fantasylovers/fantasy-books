import { NavLink } from "react-router";

export default function Header() {
  return (
    <nav>
      <ul>
        <li>
          <NavLink to="/">
            <p>Home</p>
          </NavLink>
        </li>
        <li>
          <NavLink to="/all-books">
            <p>All Books</p>
          </NavLink>
        </li>
        <li>
          <NavLink to="/book-shelf">
            <p>My Book Shelf</p>
          </NavLink>
        </li>
        <li>
          <NavLink to="/profile">
            <p>Profile</p>
          </NavLink>
        </li>
      </ul>
    </nav>
  );
}
