require('dotenv').config();
const express = require('express');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());
app.use(express.static(path.join(__dirname, '../public')));

app.get('/api/estado', (req, res) => {
    res.json({
        mensaje: 'Servidor de DinoReto funcionando correctamente'
    });
});

app.get('/api/actividades', async (req, res) => {
    try {
        const actividades = await pool.query(
            'SELECT * FROM actividad WHERE visible = 1'
        );

        res.json(actividades);
    } catch (error) {
        console.error(error);
        res.status(500).json({
            mensaje: 'Error al consultar las actividades'
        });
    }
});

app.listen(PORT, () => {
    console.log(`DinoReto funcionando en http://localhost:${PORT}`);
});

const pool = require('./db');