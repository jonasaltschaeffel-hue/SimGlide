// SimGlide Online-Konfiguration (Firebase)
// Firebase-Konsole → Projekteinstellungen (Zahnrad) → Allgemein → "Meine Apps" → Web-App → SDK-Einrichtung → "Konfiguration".
// Das Objekt "firebaseConfig" hier einfügen. Diese Werte sind öffentlich und dürfen im Repo stehen;
// geschützt werden die Daten durch die Regeln in firestore.rules.
// Bleibt "firebase" auf null, läuft SimGlide ohne Konten (Flüge nur im Browser).
window.SIMGLIDE_CONFIG = {
  firebase: {
    apiKey: "AIzaSyDoaoIkN4ccqXPazJGk198-rSPQkd22f1o",
    authDomain: "simglide-6f7c4.firebaseapp.com",
    projectId: "simglide-6f7c4",
    storageBucket: "simglide-6f7c4.firebasestorage.app",
    messagingSenderId: "171735938962",
    appId: "1:171735938962:web:812693825e761dce1e334b"
  }
};
