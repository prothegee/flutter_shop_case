# Documentation

This directory contains technical documentation for the Flutter Shop Case project.

## Documents

| File | Description |
|------|-------------|
| [HLD.md](HLD.md) | **High-Level Design** — Architecture overview with Mermaid state diagrams for authentication, products, cart, theme, navigation, checkout, background tasks, and session cache |
| [BACKEND_DATA_FETCH.md](BACKEND_DATA_FETCH.md) | **Backend API Guide** — Endpoint specifications, JSON request/response structures, and file reference map for integrating real API calls |

## Quick Navigation

### For Developers
- **Understanding the app flow** → [HLD.md](HLD.md) — Component State Diagrams section
- **Connecting to a backend** → [BACKEND_DATA_FETCH.md](BACKEND_DATA_FETCH.md)
- **Architecture overview** → [HLD.md](HLD.md) — Architecture Overview diagram

### For Backend Engineers
- **What endpoints to build** → [BACKEND_DATA_FETCH.md](BACKEND_DATA_FETCH.md) — Endpoints section
- **Expected JSON shapes** → [BACKEND_DATA_FETCH.md](BACKEND_DATA_FETCH.md) — Response examples

## Code Annotation Legend

| Marker | Meaning |
|--------|---------|
| `NOTE:` | Network request placeholder — location where API call should be added |
| `TODO:` | Work pending — usually backend integration |
| `IMPORTANT:` | Critical implementation detail (e.g., isolate threading) |
| `SESSION CACHE:` | SharedPreferences-based local storage operation |
