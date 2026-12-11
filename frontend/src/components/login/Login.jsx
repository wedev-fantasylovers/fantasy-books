import LoginForm from "./LoginForm";
import styles from "./Login.module.css";
export default function Login({ setIsLoggedIn }) {
  return (
    <main className={styles.loginbox}>
      <div className={styles.imagebox}></div>
      <div className={styles.formcontainer}>
        <LoginForm setIsLoggedIn={setIsLoggedIn} />
      </div>
    </main>
  );
}
