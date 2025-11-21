const express = require("express")
const app = express()
const PORT = 5000


app.get("/", (req,res)=>{
	res.send("Output of LAB 4 - Integrating git with Docker")
})

app.listen(PORT, ()=>console.log("Listening on", PORT));
