# QuoteSpace — Quote Generator with History

**A little inspiration for every day.**

QuoteSpace is a full-stack web application that fetches random inspirational quotes from a live external API, displays them inside an interactive glassmorphism dashboard, and automatically persists every generated quote into an SQLite database so users can search, filter, favorite, share, and analyze their quote history.

---

## Project Overview

Unlike static quote apps that rely on hardcoded arrays and lose data on refresh, QuoteSpace integrates a **React + Vite** dashboard with a **Python Flask REST API** and an **SQLite** database (`quotes.db`):

- **Real External API Connectivity:** Fetches live random quotes from the [DummyJSON Quotes API](https://dummyjson.com/quotes/random), with automatic secondary fallback to [ZenQuotes API](https://zenquotes.io/api/random) and graceful offline error/retry handling.
- **Automatic Persistence:** Every newly generated quote is saved automatically to SQLite and survives server restarts.
- **Interactive Analytics:** Dashboard KPIs and [Recharts](https://recharts.org/) visualizations are calculated directly from live SQLite records.

---

## Features

- **Dashboard Overview:** Live counts for total quotes generated, total saved quotes, quotes generated today, favorite quotes, latest quote, and a 7-day weekly activity chart.
- **Random Quote Generator:** Central quote card with category & source badges, generation timestamp, loading skeletons, Copy Quote, Web Share API (with clipboard fallback), Favorite toggle, and duplicate-safe Save Quote button.
- **Quote History:** Dedicated history page with keyword/author search, date filter, newest/oldest sorting, pagination, individual quote deletion, and Clear All History with confirmation dialog.
- **Favorites Collection:** Dedicated favorites view with search, sorting, copy/share actions, and unfavorite toggle (preserves quote history).
- **Analytics Dashboard:** Real-time Recharts visualizations for Weekly Activity, 14-Day Daily Generation Trend, 6-Month Statistics, and Most Displayed Authors.
- **Settings & Diagnostics:** Dark/Light theme toggle (persisted in `localStorage`), Clear History action, application info, and live API + SQLite connection diagnostics.
- **Beginner-Friendly Windows Launcher:** One-click `start.bat` script starts both backend and frontend servers.

---

## Technologies Used

| Layer | Technologies |
| --- | --- |
| **Frontend** | React 18, Vite, JavaScript (ES6+), CSS3 (Glassmorphism, Dark/Light Themes), Lucide React, Recharts |
| **Backend** | Python 3.12, Flask 3.1, Flask-CORS, Requests |
| **Database** | SQLite (`backend/quotes.db`, auto-initialized on first run) |
| **External APIs** | DummyJSON Quotes API (Primary), ZenQuotes API (Secondary Fallback) |

---

## Application Screenshots

> Replace the placeholders below with screenshots captured from your running local instance (`http://localhost:5173`).

- **Dashboard Overview (Dark Theme):** `docs/screenshots/dashboard-dark.png` *(placeholder)*
- **Dashboard Overview (Light Theme):** `docs/screenshots/dashboard-light.png` *(placeholder)*
- **Quote History & Search:** `docs/screenshots/history.png` *(placeholder)*
- **Analytics Charts:** `docs/screenshots/analytics.png` *(placeholder)*

---

## Architecture Overview

```text
React + Vite Frontend (http://localhost:5173)
        │  (/api/* proxied via Vite to Flask)
        ▼
Flask REST API Backend (http://localhost:5000)
  ├── routes/quote_routes.py      -> Generator, Save, History, Favorites, Delete
  ├── routes/analytics_routes.py  -> Live SQLite aggregations & Recharts series
  ├── routes/health_routes.py     -> Backend, SQLite & External API diagnostics
  ├── services/quote_api_service.py -> DummyJSON + ZenQuotes HTTP client
  └── database.py                 -> SQLite connection & schema initialization
        │
        ▼
SQLite Database (backend/quotes.db)
```

---

## Database Schema

`backend/quotes.db` is created automatically on first run with the following `quotes` table:

| Column | Type | Description |
| --- | --- | --- |
| `id` | `INTEGER PRIMARY KEY AUTOINCREMENT` | Unique quote record identifier |
| `quote_text` | `TEXT NOT NULL` | The inspirational quote text |
| `author` | `TEXT NOT NULL` | Quote author |
| `category` | `TEXT DEFAULT 'Inspiration'` | Quote category |
| `source` | `TEXT NOT NULL` | API source (e.g., `DummyJSON API`, `ZenQuotes API`) |
| `is_favorite` | `INTEGER NOT NULL DEFAULT 0` | `1` if favorited, `0` otherwise |
| `created_at` | `TEXT NOT NULL` | ISO-8601 timestamp with local timezone |

---

## API Endpoints Documentation

| Method | Endpoint | Description |
| --- | --- | --- |
| `GET` | `/api/quotes/random` | Fetch a random quote from the external API and save it to SQLite. Supports `?fallback=true` when offline. |
| `POST` | `/api/quotes/save` | Save a quote while preventing duplicate rows for the same quote. |
| `GET` | `/api/quotes/history` | Get paginated history. Query params: `search`, `date` (`YYYY-MM-DD`), `sort` (`newest` \| `oldest`), `page`, `limit`. |
| `GET` | `/api/quotes/favorites` | Get all favorited quotes. Query params: `search`, `sort`. |
| `POST` | `/api/quotes/favorite/:id` | Toggle the favorite status of a quote by ID. |
| `DELETE` | `/api/quotes/:id` | Delete a specific quote from history. |
| `DELETE` | `/api/quotes/history` | Clear all saved quotes from the database. |
| `GET` | `/api/analytics` | Return summary counts, latest quote, weekly activity, daily trend, monthly stats, and top authors. |
| `GET` | `/api/health` | Return backend and SQLite health. Pass `?check_api=true` to probe live external API connectivity. |

---

## Prerequisites

- **Python 3.10+** (with `pip` and `venv`)
- **Node.js 18+** (with `npm`)
- Internet connection for live external quote API requests

---

## Installation & Setup

### 1. Clone or Open the Project

Open the `quote-generator` folder in your terminal or code editor.

### 2. Backend Setup (Flask + SQLite)

```bash
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

*(On macOS/Linux, activate with `source venv/bin/activate`.)*

### 3. Frontend Setup (React + Vite)

Open a second terminal in the project root:

```bash
cd frontend
npm install
```

---

## Running the Project

### Option A: One-Click Windows Launcher

Double-click **`start.bat`** in the project root, or run from Command Prompt:

```bat
start.bat
```

This automatically sets up missing dependencies (if needed) and launches both the Flask backend and Vite frontend in separate windows.

### Option B: Clickable Standalone HTML File (Instant Launch)

Double-click **`QuoteSpace.html`** directly from the project root in Windows Explorer to open the dashboard immediately in your browser (`file://`):

- If the Flask backend (`http://127.0.0.1:5000`) is running, `QuoteSpace.html` automatically connects to it and stores all data in SQLite (`backend/quotes.db`).
- If the backend is not running, `QuoteSpace.html` automatically switches to **Standalone Browser Mode** (fetching live quotes from DummyJSON API and persisting history/favorites in `localStorage`).

### Option C: Run Manually in Two Terminals

**Terminal 1 — Backend:**

```bash
cd backend
venv\Scripts\activate
python app.py
```

**Terminal 2 — Frontend:**

```bash
cd frontend
npm run dev
```

*(Note: In Windows PowerShell, if `npm` script execution is restricted by ExecutionPolicy, use `npm.cmd run dev` or run in Command Prompt.)*

### Accessing the Application

- **QuoteSpace Dashboard:** `http://localhost:5173`
- **Flask API Base:** `http://localhost:5000`
- **Health Check:** `http://localhost:5000/api/health`

---

## Running Backend Tests

```bash
cd backend
venv\Scripts\python.exe -m unittest test_backend.py -v
```

---

## Troubleshooting Common Errors

- **PowerShell `npm.ps1 cannot be loaded because running scripts is disabled`:**
  Run `npm.cmd install` / `npm.cmd run dev` in PowerShell, use Command Prompt (`cmd`), or run `start.bat`.
- **External API Unavailable / Offline Error:**
  Verify internet connectivity. You can click **Retry API** or **Use Offline Fallback** in the dashboard error banner to continue testing offline.
- **Port 5000 or 5173 already in use:**
  Stop any previous server instance or run Flask with `set PORT=5001` (and update `frontend/vite.config.js` proxy target accordingly).
- **Database reset:**
  Use **Settings -> Clear History** in the UI, or stop the backend and delete `backend/quotes.db`; it will be recreated automatically on next launch.

---

## Future Enhancements

- Export quote history and favorites as JSON or CSV
- Custom user tags and personal quote collections
- Scheduled daily quote notifications
- Multi-user authentication and cloud sync

---

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
