const characters =
  "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";

const generateCode = (prefix = "GDP", length = 6) => {
  let code = "";

  for (let i = 0; i < length; i++) {
    code += characters.charAt(
      Math.floor(Math.random() * characters.length)
    );
  }

  return `${prefix}-${code}`;
};

export default generateCode;