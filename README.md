# MyBento 2.0 — Personal Productivity OS

Responsive personal productivity workspace for Android/web and Windows desktop.

## Included
- Tasks, priorities, reminders and Eisenhower matrix
- Projects with linked tasks and completion progress
- Project timeline / Gantt-style view
- Habits, calendar, study planner and fitness log
- Finance tracker and productivity analytics
- Local-first storage with JSON backup and restore
- Optional Supabase email authentication and cloud sync
- PWA service worker with cache versioning and offline app shell
- Electron desktop shell

## Run on Windows
1. Install Node.js LTS.
2. Extract this folder.
3. Open a terminal in this folder.
4. Run `npm install`.
5. Run `npm start`.

Build the Windows installer with `npm run dist` on a Windows machine.

## Run as an Android installable web app
Host the folder on an HTTPS static host, open its URL in Chrome, then choose **Install app** / **Add to Home screen**. Browser notifications require notification permission and supported service-worker behaviour. Reminder checks run while the app is open; guaranteed background delivery is not included.

## Optional Supabase sync
1. Create a Supabase project.
2. Open SQL Editor and run `supabase-setup.sql`.
3. In MyBento Settings, enter the project URL and anon/publishable key.
4. Create an account or sign in.
5. Sign in on each device using the same account.

The app stores the session locally and refreshes expired access tokens when sync is requested. Use only your project's public anon/publishable key in the client. Never put a service-role key in this app. Row-level security restricts each account to its own record.

### Conflict handling
MyBento remembers the last cloud `updated_at` separately from local edit time. If both devices have changed since their last successful sync, it asks whether to use the cloud copy or upload this device's copy. Keep regular JSON backups before first multi-device use.

## Data and privacy
Local data is stored in IndexedDB (with localStorage fallback). JSON backup excludes authentication tokens. Cloud sync is optional. Do not use this personal app as the sole store for critical business, financial, or legal records.
