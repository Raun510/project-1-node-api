import express from "express";
const app = express();



const PORT = process.env.PORT || 3000;
const DB_URL = process.env.DB_URL;
const API_KEY = process.env.API_KEY;



app.get("/", (req, res) => {
return res.json({
status: "healthy",
message: "Node.js API running in Docker",
db_url: DB_URL,
api_key_used: API_KEY ? "yes" : "no"
});
});



app.listen(PORT, () => {
console.log(`Server running on port ${PORT}`);
});
