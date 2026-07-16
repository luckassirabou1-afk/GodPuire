import app from "./app.js";

const PORT = process.env.PORT || 5000;

app.listen(PORT, () => {
    console.log(`
==================================
 GodPuire Backend
 Environment : ${process.env.NODE_ENV}
 Server running on port ${PORT}
==================================
`);
});