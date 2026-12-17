import CtaButton from "../button/CtaButton";

export default function Logout({ setIsLoggedIn }) {
  const handleLogout = () => {
    localStorage.removeItem("userId");
    setIsLoggedIn(false);
  };

  return (
    <CtaButton
      text="Log out"
      color="secondary"
      onClick={handleLogout}>
      Log out
    </CtaButton>
  );
}
