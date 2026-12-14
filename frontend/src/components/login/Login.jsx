import SignUpForm from "./SignUpForm.jsx";
import styles from "./Login.module.css";
import LoginForm from "./LoginForm.jsx";
export default function Login({ setIsLoggedIn }) {
  return (
    <main className={styles.loginbox}>
      <div className={styles.imagebox}></div>
      <div className={styles.formcontainer}>
        <LoginForm setIsLoggedIn={setIsLoggedIn} />
        <SignUpForm setIsLoggedIn={setIsLoggedIn} />
      </div>
    </main>
  );
}
