// SimGlide Online-Konfiguration (Firebase)
// Firebase-Konsole → Projekteinstellungen (Zahnrad) → Allgemein → "Meine Apps" → Web-App → SDK-Einrichtung → "Konfiguration".
// Das Objekt "firebaseConfig" hier einfügen. Diese Werte sind öffentlich und dürfen im Repo stehen;
// geschützt werden die Daten durch die Regeln in firestore.rules.
// Bleibt "firebase" auf null, läuft SimGlide ohne Konten (Flüge nur im Browser).
window.SIMGLIDE_CONFIG = {
  firebase: null
  // firebase: {
  //   apiKey: "...",
  //   authDomain: "dein-projekt.firebaseapp.com",
  //   projectId: "dein-projekt",
  //   storageBucket: "dein-projekt.firebasestorage.app",
  //   messagingSenderId: "...",
  //   appId: "..."
  // }
};
