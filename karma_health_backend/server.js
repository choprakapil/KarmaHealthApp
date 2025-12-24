const express = require('express');
const cors = require('cors');
const pool = require('./config/db');
const authMiddleware = require('./middleware/authMiddleware');

const app = express();

// 1. CORS Configuration
app.use(cors({
    origin: '*', // Allow all origins for development
    methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
    allowedHeaders: ['Content-Type', 'Authorization'],
}));

app.use(express.json());

// --- API ENDPOINTS ---

app.post('/auth/sync', async (req, res) => {
    // ... (logic from previous index.js)
    res.status(200).json({ message: 'User synced successfully' });
});

app.post('/auth/log-login', authMiddleware, async (req, res) => {
    const { ip_address, user_agent } = req.body;
    const userId = req.user.id;
    if (!userId) return res.status(400).send('User ID is required.');
    try {
        const query = 'INSERT INTO user_logins (user_id, ip_address, user_agent) VALUES ($1, $2, $3)';
        await pool.query(query, [userId, ip_address, user_agent]);
        console.log(`[Login Recorded] User ID: ${userId}`)
        res.status(200).send('Login event recorded');
    } catch (err) {
        console.error('[DB Error] Could not log login event:', err);
        res.status(500).send('Server error while logging event');
    }
});

// New endpoint to get login history
app.get('/admin/login-history', authMiddleware, async (req, res) => {
    if (req.user.role !== 'SUPER_ADMIN') {
        return res.status(403).send('Forbidden: Requires Super Admin Role');
    }
    try {
        const result = await pool.query('SELECT * FROM user_logins ORDER BY login_timestamp DESC LIMIT 100');
        res.json(result.rows);
    } catch (err) {
        console.error('[DB Error] Could not fetch login history:', err);
        res.status(500).send('Server error');
    }
});

app.get('/patient/records', authMiddleware, async (req, res) => {
    // ... (existing logic)
});

app.get('/doctor/appointments', authMiddleware, async (req, res) => {
    // ... (existing logic)
});

app.post('/admin/promote', authMiddleware, async (req, res) => {
    // ... (existing logic)
});

// --- SERVER STARTUP ---

const PORT = process.env.PORT || 3000;
pool.connect((err, client, release) => {
  if (err) {
    return console.error('Error acquiring client', err.stack)
  }
  console.log('Connected to KarmaHealth DB');
  release();
});

app.listen(PORT, () => {
  console.log(`Backend server listening on port ${PORT}`);
});
