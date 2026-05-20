import express from "express";
import { pool } from "../db.js";

const router = express.Router();

// Obtener alfabeto
router.get("/alfabeto", async (req, res, next) => {
  try {
    const [rows] = await pool.query("SELECT id, letter,pronunciation, type FROM Alfabeto");
    res.json(rows);
  } catch (error) {
    next(error);
  }
});

// Obtener ejemplos por letra (VALIDADO)
router.get("/ejemplos/:letter", async (req, res, next) => {
  try {
    let { letter } = req.params;

    // Validación básica (evita cosas raras)
    if (!letter || typeof letter !== "string" || letter.length > 10) {
      return res.status(400).json({ error: "Parámetro inválido" });
    }

    // Sanitizar
    letter = letter.trim();

    // Buscar letra
    const [letterRow] = await pool.query(
      "SELECT id FROM Alfabeto WHERE BINARY letter = ?",
      [letter]
    );

    if (letterRow.length === 0) {
      return res.status(404).json({ error: "Letra no encontrada" });
    }

    const letterId = letterRow[0].id;

    // Ejemplos
    const [examples] = await pool.query(
      `SELECT id, word, audio, image, interpretation
       FROM Ejemplos
       WHERE letter_id = ?`,
      [letterId]
    );

    res.json(examples);
  } catch (error) {
    next(error);
  }
});

// Obtener TODOS los ejemplos (para el juego)
router.get("/ejemplos", async (req, res, next) => {
  try {
      const BASE_URL = process.env.BASE_URL || "http://localhost:3000";

      const [rows] = await pool.query(
        "SELECT word, audio, image FROM Ejemplos"
      );

      const fixed = rows.map(r => ({
        ...r,
        image: `${BASE_URL}/${r.image}`,
        audio: `${BASE_URL}/${r.audio}`
      }));

      res.json(fixed);
  } catch (error) {
    next(error);
  }
});

export default router;