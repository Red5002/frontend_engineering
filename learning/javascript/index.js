function initializeForm() {
  const registrationForm = document.querySelector("#registration-form");

  if (registrationForm === null) {
    console.error("registration form does not exist");
    return;
  }
  const emailInput = document.querySelector("#email");
  const messageParagraph = document.querySelector("#message");
  const submitButton = registrationForm.querySelector('button[type="submit"]');

  if (
    submitButton === null ||
    emailInput === null ||
    messageParagraph === null
  ) {
    console.error("DOM element does not exist");
    return;
  }

  async function fetchData(event) {
    event.preventDefault();

    const formData = new FormData(registrationForm);
    const email = formData.get("email");
    const password = formData.get("password");
    if (!email?.trim() || !password?.trim()) {
      messageParagraph.textContent = "All fields are required";
      return;
    }

    if (!emailInput.checkValidity()) {
      messageParagraph.textContent = "Enter a valid email address";
      return;
    }

    submitButton.disabled = true;

    const requestBody = { email: email, password: password };
    const parsedJsonBody = JSON.stringify(requestBody);

    try {
      const response = await fetch("/api/register", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: parsedJsonBody,
      });
      if (response.ok) {
        const data = await response.json();
        messageParagraph.textContent = data.message;
      } else {
        throw new Error("Form submission failed");
      }
    } catch (error) {
      messageParagraph.textContent = error.message;
    } finally {
      submitButton.disabled = false;
    }
  }

  registrationForm.addEventListener("submit", fetchData);
}

initializeForm();
