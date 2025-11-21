// test-login.js
import fetch from "node-fetch";

(async () => {
  try {
    const res = await fetch('http://localhost:4000/v1/login', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email: 'first@admin.com', password: 'first@admin.com' })
    });

    const data = await res.json();
    console.log("Réponse API:", data);
  } catch (err) {
    console.error("Erreur:", err);
  }
})();