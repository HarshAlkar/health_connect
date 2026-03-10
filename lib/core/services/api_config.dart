/// Backend base URL for sync (so offline data appears on doctor dashboard).
/// - Android emulator: 10.0.2.2 = host machine → use http://10.0.2.2:3000
/// - Real device: use your PC's IP, e.g. http://192.168.1.5:3000 (same Wi‑Fi as phone)
/// - Backend must be running: cd backend && npm start
const String kApiBaseUrl = 'http://10.0.2.2:3000';
