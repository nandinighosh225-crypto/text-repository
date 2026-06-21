const express = require("express");
const mysql = require("mysql2");
const cors = require("cors");
const path = require("path");

const app = express();
app.use(cors());
app.use(express.json());

app.use(express.static(path.join(__dirname, "public")));

const db = mysql.createConnection({
  host: "localhost",
  user: "root",
  password: "",
  database: "course_registration"
});

db.connect(err => {
  if (err) {
    console.error("MySQL connection failed:", err);
    return;
  }
  console.log("MySQL Connected");
});

app.get("/courses", (req, res) => {
  db.query("SELECT * FROM courses", (err, result) => {
    if (err) return res.status(500).json([]);
    res.json(result);
  });
});

app.post("/register", (req, res) => {
  const { student_name, student_email, course_id } = req.body;

  db.query(
    "INSERT INTO registrations (student_name, student_email, course_id) VALUES (?, ?, ?)",
    [student_name, student_email, course_id],
    err => {
      if (err) return res.status(500).json({ message: "Error" });
      res.json({ message: "Registered successfully" });
    }
  );
});

app.get("/mycourses", (req, res) => {
  const email = req.query.email;

  const sql = `
    SELECT c.name AS course_name
    FROM registrations r
    JOIN courses c ON r.course_id = c.id
    WHERE r.student_email = ?
  `;

  db.query(sql, [email], (err, result) => {
    if (err) return res.status(500).json([]);
    res.json(result);
  });
});

app.listen(3000, () => {
  console.log("Server running at http://localhost:3000");
});
