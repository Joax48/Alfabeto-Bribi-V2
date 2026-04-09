import { pool } from "../db.js";
import fs from "fs";
import path from "path";

const BASE_PATH = path.resolve("uploads");
const BASE_URL = "http://localhost:3000";

async function fileExists(localPath) {
  return fs.existsSync(localPath);
}

async function urlExists(url) {
  try {
    const res = await fetch(url);
    return res.ok;
  } catch {
    return false;
  }
}

async function runChecks() {
  console.log("Iniciando validación de datos...\n");

  try {
    const [rows] = await pool.query(`
      SELECT e.id, e.word, e.image, e.audio, e.letter_id,
             a.id as letter_exists
      FROM Ejemplos e
      LEFT JOIN Alfabeto a ON e.letter_id = a.id
    `);

    let errors = 0;

    for (const r of rows) {
      console.log(`Verificando: ${r.word}`);

      // 1. Validar relación con Alfabeto
      if (!r.letter_exists) {
        console.log(`ERROR: FK inválida -> ${r.letter_id}`);
        errors++;
      }

      // 2. Validar archivos locales
      const imgPath = path.join(BASE_PATH, r.image.replace("uploads/", ""));
      const audPath = path.join(BASE_PATH, r.audio.replace("uploads/", ""));

      if (!fileExists(imgPath)) {
        console.log(`ERROR: Imagen no existe -> ${r.image}`);
        errors++;
      }

      if (!fileExists(audPath)) {
        console.log(`ERROR: Audio no existe -> ${r.audio}`);
        errors++;
      }

      // 3. Validar URLs accesibles
      const imgURL = `${BASE_URL}/${r.image}`;
      const audURL = `${BASE_URL}/${r.audio}`;

      const imgOk = await urlExists(imgURL);
      const audOk = await urlExists(audURL);

      if (!imgOk) {
        console.log(`ERROR: Imagen no accesible -> ${imgURL}`);
        errors++;
      }

      if (!audOk) {
        console.log(`ERROR: Audio no accesible -> ${audURL}`);
        errors++;
      }

      // 4. Validar formato de rutas
      if (!r.image.startsWith("uploads/")) {
        console.log(`ADVERTENCIA: Ruta de imagen sospechosa -> ${r.image}`);
      }

      if (!r.audio.startsWith("uploads/")) {
        console.log(`ADVERTENCIA: Ruta de audio sospechosa -> ${r.audio}`);
      }

      console.log("");
    }

    console.log("================================");

    if (errors === 0) {
      console.log("Validación completada sin errores");
    } else {
      console.log(`Se encontraron ${errors} errores`);
    }

  } catch (err) {
    console.error("Error durante la validación:", err);
  } finally {
    process.exit();
  }
}

runChecks();