const express = require("express");
const cors = require("cors");

const app = express();

app.use(cors());
app.use(express.json());

// TEST ROUTE
app.get("/", (req, res) => {
  res.send("Server is running");
});

// LOGIN (DUMMY)
app.post("/api/auth/login", (req, res) => {
  res.json({ message: "Login successful" });
});

// REGISTER (DUMMY)
app.post("/api/auth/register", (req, res) => {
  res.json({ message: "Register successful" });
});

app.listen(5000, () => {
  console.log("Server running on port 5000");
});
