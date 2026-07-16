import express from "express";
import cors from "cors";
import helmet from "helmet";
import morgan from "morgan";

import ApiError from "./utils/ApiError.js";
import errorHandler from "./middlewares/errorHandler.middleware.js";

const app = express();

/*
|--------------------------------------------------------------------------
| Global Middlewares
|--------------------------------------------------------------------------
*/

app.use(cors());

app.use(helmet());

app.use(express.json());

app.use(express.urlencoded({ extended: true }));

app.use(morgan("dev"));

/*
|--------------------------------------------------------------------------
| Home Route
|--------------------------------------------------------------------------
*/

app.get("/", (req, res) => {
  res.status(200).json({
    success: true,
    application: "GodPuire Backend",
    version: "1.0.0",
    message: "Welcome to GodPuire API",
  });
});

/*
|--------------------------------------------------------------------------
| Health Check
|--------------------------------------------------------------------------
*/

app.get("/health", (req, res) => {
  res.status(200).json({
    success: true,
    status: "UP",
    timestamp: new Date(),
  });
});
app.use("/api/v1", routes);
/*
|--------------------------------------------------------------------------
| Unknown Route (404)

|--------------------------------------------------------------------------
*/

app.use((req, res, next) => {
  next(new ApiError(404, "Route not found"));
});

/*
|--------------------------------------------------------------------------
| Global Error Handler
|--------------------------------------------------------------------------
*/

app.use(errorHandler);

export default app;