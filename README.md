# AI-Powered Women Safety Tracker (FYP)

Standalone ESP32 + LTE Cat-1 4G/GNSS (LILYGO T-A7670E) wearable tracker with a Flutter guardian mobile app and cloud/MQTT backend.

## Repository Structure
- `firmware/` — ESP32, SIM/4G, GPS, MPU6050, and TinyML code
- `app/` — Flutter guardian mobile application
- `backend/` — API server, MQTT broker setup, database, and AI model training
- `docs/` — Proposal, SRS, diagrams, BOM, and test reports

## Agreed Device-to-Server JSON Format
```json
{
  "device_id": "W001",
  "lat": 31.4504,
  "lng": 73.1350,
  "battery": 85,
  "alert": true,
  "time": "2026-12-06T22:00:00Z"
}
```
