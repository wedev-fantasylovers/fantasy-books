import styles from "./InputField.module.css";
// for å impirtere til andre filer gi den input typen og style fargen:  <InputField type="text" style="light" id="title", name="title" {...register("title")} />

export default function InputField({ type = "text", variant = "dark", id, label, placeholder, ...props }) {
  return (
    <div className={styles.container}>
      <label htmlFor={id}>{label}</label>
      <input
        type={type}
        id={id}
        className={styles[variant]}
        {...props}
        placeholder={placeholder}
      />
    </div>
  );
}
