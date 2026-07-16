import ApiError from "../utils/ApiError.js";

const requirePlatformRole = (...roles) => {
  return (req, res, next) => {
    if (!req.user) {
      return next(new ApiError(401, "Authentication required."));
    }

    const isPlatformUser = req.user.church_id === null;

    if (!isPlatformUser) {
      return next(
        new ApiError(
          403,
          "Only GodPuire platform administrators can access this resource."
        )
      );
    }

    if (!roles.includes(req.user.role)) {
      return next(
        new ApiError(
          403,
          "You do not have permission to perform this action."
        )
      );
    }

    next();
  };
};

export default requirePlatformRole;