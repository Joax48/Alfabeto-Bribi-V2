import express from "express";
import cors from "cors";
import helmet from "helmet";
import rateLimit from "express-rate-limit";
import dotenv from "dotenv";
import path from "path"
import alphabetRoutes from "./routes/alphabet.js";

dotenv.config();

const app = express();

app.use(
  helmet({
    crossOriginResourcePolicy: { policy: "cross-origin" },
  })
);

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 min
  max: 1000, // máx 100 requests por IP
});
app.use(limiter);

//(IMPORTANTE: restringe en producción)
app.use(cors({
  origin: "http://localhost:5173",
}));

app.use(express.json());

// rutas
app.use("/api", alphabetRoutes);
app.use("/uploads", express.static("uploads", {
  setHeaders: (res) => {
    res.set("Access-Control-Allow-Origin", "*");
  }
}));

// manejo global de errores
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).json({ error: "Error interno del servidor" });
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`Servidor seguro en http://localhost:${PORT}`);
});