// server.js placeholder
// Copy the detailed server.js from the prototype document here.
const express = require('express');
const app = express();
app.get('/', (req,res)=>res.send('Backend running'));
app.listen(3000, ()=>console.log('Backend on 3000'));
