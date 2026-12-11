import { NavLink } from "react-router";
import styles from "./NavBar.module.css";

export default function NavBar() {
  return (
    <nav className={styles.navbar}>
      <ul className={styles.navContent}>
        <li>
          <NavLink to="/">
            <div className={styles.home}>
              <img
                src="/assets/icons/fantasybooks-logo.svg"
                alt=""
              />
              <p>Home</p>
            </div>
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
