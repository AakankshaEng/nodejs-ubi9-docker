const express = require('express');
const app = express();

app.get('/', (req, res) => {
    res.send('Hello! Node.js application running on UBI 9 Docker!');
});

app.get('/health', (req, res) => {
    res.status(200).send('Healthy');
});

app.listen(3000, '0.0.0.0', () => {
    console.log('Node.js application listening on port 3000');
});
