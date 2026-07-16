import ApiError from "../utils/ApiError.js";

const validate = (schema) => {
  return (req, res, next) => {
    try {
      schema.parse(req.body);
      validate(schema, "body")
      validate(schema, "query")
      validate(schema, "params")
      next();
    } catch (error) {
      return next(
        new ApiError(
          400,
          "Validation failed.",
          error.errors
        )
      );
    }
  };
};

export default validate;