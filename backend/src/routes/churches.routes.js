import { Router } from "express";

import ChurchesController from "../controllers/churches.controller.js";

// Ces middlewares seront activés plus tard
// import authMiddleware from "../middlewares/auth.middleware.js";
// import requirePlatformRole from "../middlewares/requirePlatformRole.middleware.js";

const router = Router();

/*
|--------------------------------------------------------------------------
| Public Routes
|--------------------------------------------------------------------------
*/

router.get(
  "/public",
  ChurchesController.getPublicChurches
);

router.get(
  "/:id",
  ChurchesController.getChurchById
);

/*
|--------------------------------------------------------------------------
| Admin Routes
|--------------------------------------------------------------------------
*/

// Plus tard on ajoutera les middlewares
router.get(
  "/",
  ChurchesController.getAllChurches
);

router.post(
  "/",
  ChurchesController.createChurch
);

router.patch(
  "/:id",
  ChurchesController.updateChurch
);

router.delete(
  "/:id",
  ChurchesController.deleteChurch
);

export default router;