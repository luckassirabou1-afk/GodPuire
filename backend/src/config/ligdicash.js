import env from "./env.js";

const ligdicashConfig = {
  apiKey: env.ligdicash.apiKey,
  apiSecret: env.ligdicash.apiSecret,
  baseUrl: env.ligdicash.baseUrl,

  endpoints: {
    payment: "/redirect/checkout-invoice/create",
    verify: "/invoice/verify",
    payout: "/transfer/send",
  },
};

export default ligdicashConfig;