import ApiError from "../utils/ApiError.js";

const tenantScope = (req, res, next) => {
  if (!req.user) {
    return next(new ApiError(401, "Authentication required."));
  }

  // Les administrateurs plateforme ne sont pas limités
  if (
    ["super_admin", "staff_tech", "staff_marketing"].includes(req.user.role)
  ) {
    return next();
  }

  // church_id envoyé dans le body
  if (
    req.body.church_id &&
    req.body.church_id !== req.user.church_id
  ) {
    return next(
      new ApiError(
        403,
        "You cannot access another church's resources."
      )
    );
  }

  // church_id envoyé dans l'URL
  if (
    req.params.church_id &&
    req.params.church_id !== req.user.church_id
  ) {
    return next(
      new ApiError(
        403,
        "You cannot access another church's resources."
      )
    );
  }

  // church_id envoyé dans la query
  if (
    req.query.church_id &&
    req.query.church_id !== req.user.church_id
  ) {
    return next(
      new ApiError(
        403,
        "You cannot access another church's resources."
      )
    );
  }

  next();
};

export default tenantScope;