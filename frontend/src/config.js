// API Configuration
// Use environment variable if available, otherwise use EC2 backend URL with HTTPS
// Note: Self-signed certificate - users will need to accept the certificate warning
export const API_BASE_URL =
import.meta.env.VITE_API_URL || 'http://localhost:3000';
