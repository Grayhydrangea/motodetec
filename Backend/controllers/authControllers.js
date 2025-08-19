const axios = require('axios');
const { auth, db } = require('../firebase/firebase');

exports.register = async (req, res) => {
 try {
   const { email, password, name, phone, role, plate } = req.body;
   const userRecord = await auth.createUser({ email, password });
   const uid = userRecord.uid;
   await db.collection('users').doc(uid).set({
     uid,
     name,
     phone,
     email,
     role
   });
   
   if (role === 'student' && plate) {
     await db.collection('license_plates').doc(plate).set({
       plate,
       ownerUid: uid,
       registeredAt: new Date()
     });
   }
   
   res.status(201).json({ uid });
 } catch (err) {
   console.error('[Register Error]', err.message);
   res.status(500).json({ error: 'Register failed' });
 }
};

exports.login = async (req, res) => {
  try {
    const { email, password } = req.body;
    const response = await axios.post(
      `https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=${process.env.FIREBASE_API_KEY}`,
      {
        email,
        password,
        returnSecureToken: true,
      }
    );
    res.status(200).json({
      idToken: response.data.idToken,
      uid: response.data.localId,
    });
  } catch (err) {
    console.error('[Login Error]', err.response?.data || err.message); // 👈 เพิ่มจุดนี้
    res.status(401).json({ error: 'Invalid email or password' });
  }
};