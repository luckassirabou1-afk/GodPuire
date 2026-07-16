import logger from "../utils/logger.js";

const auditLog = (action) => {
  return (req, res, next) => {
    INSERT INTO audit_logs
    ({
      action,
      user: req.user?.id,
      role: req.user?.role,
      church: req.user?.church_id,
      method: req.method,
      url: req.originalUrl,
      date: new Date().toISOString(),
    });

    next();
  };
};

export default auditLog;