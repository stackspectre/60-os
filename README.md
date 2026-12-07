# 60 / Consistency OS — Premium Tracker

A responsive, local-first 60-day dashboard with a premium light/dark interface.

## Included
- 60-day habit checklist and completion overview
- Daily training/recovery, date, notes and three priorities
- Weekly rhythm, weekly reflections and phase guide
- Light, dark and system appearance modes
- Four accent palettes and comfortable/compact density
- Automatic browser-local saving
- JSON export and restore
- Optional private cross-device sync with Supabase Auth + Row Level Security
- Mobile-friendly layout and keyboard-accessible controls

## Start locally
Open `index.html` in a modern browser. Local data is stored in that browser profile. Keep regular JSON backups.

## Enable cross-device sync
This app is not hosted as a public website by this package. To use cloud sync:

1. Create a Supabase project.
2. In Supabase, open **SQL Editor**, paste `supabase_setup.sql`, and run it.
3. Deploy this folder to an HTTPS static host (for example, GitHub Pages, Netlify or Cloudflare Pages).
4. Open the deployed site on each device. Select **Cloud sync** and enter the same Supabase project URL and anon/publishable key.
5. Create an account on the first device, confirm the email if requested, then sign in on each device using the same account.

Only use the anon/publishable client key. Never put a Supabase service-role key in a browser app.

## Data behaviour and safety
- Local saves are immediate. Cloud saves are debounced and require an internet connection.
- On first sign-in, existing cloud data is loaded if present. If no cloud record exists, the local tracker is uploaded.
- If cloud data already exists, it takes precedence over the local copy at sign-in. Export a backup before switching accounts or devices.
- This is a simple single-user sync model: concurrent edits made offline on different devices are not merged field-by-field; the last successful cloud save can overwrite earlier changes. Avoid editing the same day on multiple offline devices at once.
- Supabase credentials are stored in the browser's local storage on each device. The public anon/publishable key is intended for browser use; RLS policies protect each user's row.
- The app does not collect analytics or send data anywhere except your own Supabase project when you explicitly configure and sign in.
- Back up regularly with **Export**. Keep your backup file somewhere private.

## Customisation
Theme, accent and density settings are stored locally per device. Your actual tracker data is separate and can sync through Supabase.
