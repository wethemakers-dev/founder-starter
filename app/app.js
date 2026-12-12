// The whole product, for now. One form, one message.
// Rule: no secrets, no real customer data, one task at a time.

const form = document.getElementById("form");
const message = document.getElementById("message");

form.addEventListener("submit", (event) => {
  event.preventDefault();
  const name = new FormData(form).get("name").trim();
  message.textContent = name ? `Hello, ${name}. The setup works.` : "Type a name first.";
});
