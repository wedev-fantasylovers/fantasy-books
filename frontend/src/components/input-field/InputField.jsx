import styles from "./InputField.module.css";
// for å impirtere til andre filer gi den input typen og style fargen:  <InputField type="text" style="light" id="title", name="title" {...register("title")} />

export default function InputField({ type = "text", variant, id, label, ...props }) {
  return (
    <div>
      <label htmlFor={id}>{label}</label>
      <input
        type={type}
        id={id}
        className={styles[variant]}
        {...props}
      />
    </div>
  );
}
