const express = require('express');
const app = express();
const port = 3000;

app.get("/", (req, res) =>{
    res.send("<h1>Hello World.!</h1>");
});


app.get("/:id", (req, res) =>{
    res.send(`The id is ${req.id}`);
});



app.listen(port, () =>{
    console.log(`The app is running on port ${port}`);
});