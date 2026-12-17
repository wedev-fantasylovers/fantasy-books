import { useOutletContext } from "react-router";
import { useState } from "react";
import BoxContainer from "../ui/BoxContainer.jsx";
import FormatDate from "../utils/formatDate.jsx";
import EditableName from "./EditableName.jsx";
import Logout from "../login/Logout.jsx";
import styles from "./Profile.module.css";

export default function Profile() {
  const { user, setUser, setIsLoggedIn } = useOutletContext();

  const [isEditingName, setIsEditingName] = useState(false);

  return (
    user && (
      <section>
        <div className="heading">
          <h1>@{user.username}</h1>
          <p>Fantasy lover since {FormatDate(user.user_created)}</p>
        </div>

        <div className={styles.userDetails}>
          <div className="deco-frame"></div>
          <h2>Your details</h2>
          <div className={styles.editUserForm}>
            <EditableName
              user={user}
              setUser={setUser}
              onEditingChange={setIsEditingName}
            />
          </div>
          {!isEditingName && <Logout setIsLoggedIn={setIsLoggedIn} />}
        </div>
      </section>
    )
  );
}
