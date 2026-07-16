import admin from "../config/firebaseAdmin.js";
import pool from "../config/db.js";
import ApiError from "../utils/ApiError.js";

const authMiddleware = async (req, res, next) => {
  try {
    const authorization = req.headers.authorization;

    if (!authorization || !authorization.startsWith("Bearer ")) {
      return next(new ApiError(401, "Authentication required."));
    }

    const token = authorization.split(" ")[1];

    const decoded = await admin.auth().verifyIdToken(token);

    const result = await pool.query(
      `
      SELECT
          id,
          firebase_uid,
          full_name,
          email,
          role,
          church_id,
          is_active
      FROM users
      WHERE firebase_uid=$1
      `,
      [decoded.uid]
    );

    if (result.rows.length === 0) {
      return next(new ApiError(404, "User not found."));
    }

    const user = result.rows[0];

    if (!user.is_active) {
      return next(new ApiError(403, "Your account has been disabled."));
    }

    req.user = user;

    next();
  } catch (error) {
    next(new ApiError(401, "Invalid authentication token."));
  }
};

export default authMiddleware;