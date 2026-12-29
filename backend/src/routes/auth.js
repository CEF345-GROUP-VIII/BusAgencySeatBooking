const router = require('express').Router();
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const db = require('../db');

const isText = (v) => typeof v === 'string' && v.trim() !== '';

// A1: register (always creates a passenger)
router.post('/register', async (req, res, next) => {
  try {
    const { full_name, email, phone, password } = req.body || {};
    if (![full_name, email, phone, password].every(isText) || password.length < 8) {
      return res.status(400).json({ error: 'All fields are required; password needs 8+ characters' });
    }
    const hash = await bcrypt.hash(password, 10);
    const [result] = await db.execute(
      'INSERT INTO users (full_name, email, phone, password_hash) VALUES (?, ?, ?, ?)',
      [full_name.trim(), email.trim().toLowerCase(), phone.trim(), hash]
    );
    res.status(201).json({ id: result.insertId, full_name: full_name.trim() });
  } catch (err) {
    if (err.code === 'ER_DUP_ENTRY') {
      return res.status(409).json({ error: 'Email already registered' });
    }
    next(err);
  }
});

// A2: login
router.post('/login', async (req, res, next) => {
  try {
    const { email, password } = req.body || {};
    if (!isText(email) || !isText(password)) {
      return res.status(401).json({ error: 'Wrong email or password' });
    }
    const [rows] = await db.execute(
      'SELECT id, password_hash, role FROM users WHERE email = ?',
      [email.trim().toLowerCase()]
    );
    const user = rows[0];
    if (!user || !(await bcrypt.compare(password, user.password_hash))) {
      return res.status(401).json({ error: 'Wrong email or password' });
    }
    const token = jwt.sign({ id: user.id, role: user.role }, process.env.JWT_SECRET, { expiresIn: '1d' });
    res.json({ token });
  } catch (err) {
    next(err);
  }
});

module.exports = router;
