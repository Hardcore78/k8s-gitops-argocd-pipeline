import { useEffect, useState } from "react";

function App() {
  const [message, setMessage] = useState("Chargement...");

  useEffect(() => {
    const apiUrl = `${window.location.protocol}//${window.location.hostname}:30081/message`;

    fetch(apiUrl)
      .then((res) => res.json())
      .then((data) => setMessage(data.message))
      .catch((err) => {
        console.error("API ERROR:", err);
        setMessage("Erreur API");
      });
  }, []);

  return (
    <div style={{ padding: "2rem", fontFamily: "Arial" }}>
      <h1>Hello World Frontend</h1>
      <p>{message}</p>
    </div>
  );
}

export default App;
