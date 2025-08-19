const admin = require('firebase-admin');
const serviceAccount = require('./serviceAccountKey.json');
admin.initializeApp({
 credential: admin.credential.cert(serviceAccount),
 storageBucket: "motodetec-entry-exit.appspot.com"
});
const db = admin.firestore();
const auth = admin.auth();
const bucket = admin.storage().bucket();

console.log('Loaded Firebase service account for project:', serviceAccount.project_id); 

module.exports = { admin, db, auth, bucket };