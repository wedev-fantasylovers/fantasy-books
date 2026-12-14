import Button from "../button/Button.jsx";
import { useOutletContext } from "react-router";

export default function Home() {
  const { user } = useOutletContext();
  console.log("This is user in the home.jsx", user);
  return (
    <>
      <section>
        <h1>Home</h1>

        <div>
          <h2>Welcome back {user?.firstname}</h2>
        </div>
        <Button
          text="Button primary"
          color="primary"
        />
        <Button
          text="Button secondary"
          color="secondary"
        />
      </section>
    </>
  );
}
