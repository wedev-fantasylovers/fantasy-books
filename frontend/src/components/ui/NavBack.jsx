import { useNavigate, useLocation } from "react-router";
import styles from "./NavBack.module.css";

export default function NavBack() {
  const navigate = useNavigate();
  const location = useLocation();

  const goBack = () => navigate(-1);

  return (
    <button
      type="button"
      className={styles.navBack}
      onClick={goBack}>
      [ ← Go Back ]
    </button>
  );
}
