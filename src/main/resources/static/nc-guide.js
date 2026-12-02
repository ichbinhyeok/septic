(() => {
  const button = document.getElementById("nc-copy");
  const message = document.getElementById("nc-message");
  button.hidden = false;
  button.addEventListener("click", async () => {
    try {
      await navigator.clipboard.writeText(message.innerText);
      button.nextElementSibling.textContent = "Copied";
    } catch {
      window.getSelection().selectAllChildren(message);
      button.nextElementSibling.textContent = "Copy the selected text.";
    }
  });
})();
