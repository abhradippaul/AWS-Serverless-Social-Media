import dotenv from "dotenv"
import express from "express";
import serverless from "serverless-http"

dotenv.config()

const app = express();
const isLocal = process.env.APP_ENV === 'local' && !process.env.LAMBDA_TASK_ROOT;

app.use(express.json());

// Basic response route
app.get("/", (req, res) => {
  res.json({
    status: "healthy",
    service: "auth-service",
    timestamp: new Date().toISOString(),
    message: "Auth service is up and running"
  });
});

// Basic authentication placeholder route
app.post("/api/auth/login", (req, res) => {
  const { username, password } = req.body;
  if (!username || !password) {
    return res.status(400).json({ error: "Username and password are required" });
  }

  // Basic mock response
  res.json({
    success: true,
    message: "Login successful (mocked)",
    user: {
      id: "usr-123456",
      username,
      role: "user"
    },
    token: "mock-jwt-token-xyz"
  });
});

export const handler = serverless(app);

if (isLocal) {
  const PORT = process.env.PORT || 8001;
  app.listen(PORT, () => {
    console.log(`Auth service listening at http://localhost:${PORT}`);
  });
}