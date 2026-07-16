import dotenv from "dotenv";

dotenv.config();

const env = {
  nodeEnv: process.env.NODE_ENV || "development",

  port: Number(process.env.PORT) || 5000,

  database: {
    host: process.env.DB_HOST,
    port: Number(process.env.DB_PORT),
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
  },

  firebase: {
    projectId: process.env.FIREBASE_PROJECT_ID,
    clientEmail: process.env.FIREBASE_CLIENT_EMAIL,
    privateKey: process.env.FIREBASE_PRIVATE_KEY?.replace(/\\n/g, "\n"),
  },

  ligdicash: {
    apiKey: process.env.LIGDICASH_API_KEY,
    apiSecret: process.env.LIGDICASH_API_SECRET,
    baseUrl: process.env.LIGDICASH_BASE_URL,
  },

  jwtSecret: process.env.JWT_SECRET,
};

export default env;