import { Router } from "express";

import churchesRoutes from "./churches.routes.js";

const router = Router();

/*
|--------------------------------------------------------------------------
| API V1
|--------------------------------------------------------------------------
*/

router.use(
  "/churches",
  churchesRoutes
);

export default router;