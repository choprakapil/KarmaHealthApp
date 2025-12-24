const express = require('express');
const cors = require('cors');
const pool = require('./config/db');
const authMiddleware = require('./middleware/authMiddleware');

const app = express();
app.use(cors());
app.use(express.json());

app.post('/auth/sync', async (req, res) => {
    const { firebase_uid, phone, email } = req.body;
    try {
        const existingUser = await pool.query('SELECT * FROM users WHERE firebase_uid = $1', [firebase_uid]);
        if (existingUser.rows.length > 0) {
            const updatedUser = await pool.query('UPDATE users SET phone = $1, email = $2 WHERE firebase_uid = $3 RETURNING *', [phone, email, firebase_uid]);
            res.json(updatedUser.rows[0]);
        } else {
            const newUser = await pool.query('INSERT INTO users (id, firebase_uid, role, phone, email) VALUES (uuid_generate_v4(), $1, \'FITNESS_USER\', $2, $3) RETURNING *', [firebase_uid, phone, email]);
            res.json(newUser.rows[0]);
        }
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server Error');
    }
});

app.get('/patient/records', authMiddleware, async (req, res) => {
    if (req.user.role !== 'PATIENT' && req.user.role !== 'DOCTOR') {
        return res.status(403).send('Forbidden');
    }
    // Logic to fetch records
    res.send('Records fetched successfully');
});

app.get('/doctor/appointments', authMiddleware, async (req, res) => {
    if (req.user.role !== 'DOCTOR') {
        return res.status(403).send('Forbidden');
    }
    // Logic to fetch appointments
    res.send('Appointments fetched successfully');
});

app.post('/admin/promote', authMiddleware, async (req, res) => {
    if (req.user.role !== 'SUPER_ADMIN') {
        return res.status(403).send('Forbidden');
    }
    const { userId } = req.body;
    try {
        const result = await pool.query('UPDATE users SET role = \'PATIENT\' WHERE id = $1 AND role = \'FITNESS_USER\' RETURNING *', [userId]);
        if (result.rows.length === 0) {
            return res.status(404).send('User not found or not a FITNESS_USER');
        }
        res.json(result.rows[0]);
    } catch (err) {
        console.error(err.message);
        res.status(500).send('Server Error');
    }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
