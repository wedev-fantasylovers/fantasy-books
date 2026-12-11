import "./InputField.modules.css";
// for å impirtere til andre filer gi den input typen og style fargen:  <InputField type="text" style="light" id="title", name="title" {...register("title")} />

export default function InputField({ type = "text", variant, id, ...props }) {
  return (
    <div>
      <input type={type} id={id} className={variant} {...props} />
    </div>
  );
}
