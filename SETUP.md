# HYROX RACE — starter prototype

## What's included
- Responsive browser game for phone and desktop.
- HYROX Open-inspired 16-stage course (8 virtual run legs + 8 workout stations).
- Arcade and Realistic labels/modes.
- Local demo leaderboard.
- Optional Supabase anonymous sign-in, room presence, room broadcasts, and online result storage.

**Important:** This is an early game prototype. It uses 10 button actions per stage as simplified virtual game units. It is not an official HYROX timing or scoring system. Online room presence and broadcast are starter-level; the app does not yet synchronize a full race simulation between players. Public leaderboard submissions are client-submitted and can be cheated. Do not present it as an audited competition until server-side validation is implemented.

## Run locally
The quickest path is to open `index.html` in a modern browser. For local development, a simple static server is recommended, e.g. `python -m http.server 8000`, then open `http://localhost:8000`.

## Enable online rooms and database
1. Create a project at https://supabase.com/.
2. In the Supabase dashboard, open SQL Editor and run all of `supabase.sql`.
3. In Authentication > Providers, enable Anonymous Sign-Ins.
4. Open Project Settings > API. Copy the Project URL and the publishable key (or legacy anon key).
5. In `index.html`, set `SUPABASE_URL` and `SUPABASE_ANON_KEY` near the top of the module script.
   - The publishable/anon key is intended for browser use with RLS enabled.
   - NEVER use the `service_role` or secret key in browser code.
6. Host the folder using Vercel or another static host.

## Deploy with GitHub + Vercel
1. Create a GitHub account and a new repository named `hyrox-race`.
2. Upload `index.html` and `supabase.sql` to the repository root.
3. Sign in to https://vercel.com/ and choose Add New > Project.
4. Import the `hyrox-race` repository. For this plain static starter, no build command is required; output directory can be `.`.
5. Deploy. Vercel gives you a public URL.
6. Test the URL on your phone and PC. To enable online features, ensure the Supabase URL and publishable key are set in the deployed `index.html`, then redeploy.

## Test multiplayer
1. Open the deployed URL in two different browsers/devices.
2. On device A, enter a name and a room code, then choose Create room.
3. On device B, enter the same code and choose Join room.
4. Both should appear in the room competitor presence list.
5. Start and progress a race; the other client should receive a small race-progress broadcast notice.

## Before a real worldwide competition
- Replace client-submitted finish times with a trusted server-side race completion function.
- Add server-side validation of allowed stage transitions, timestamps, division, race mode, room membership, and replay protection.
- Use private Realtime channels and authorization policies for private rooms.
- Add rate limits, moderation/reporting, account recovery, privacy policy, terms, anti-cheat controls, and database backups.
- Add a true synchronized race clock and server-authoritative race state.
- Confirm the rules, weights, distances, and movement standards against the current official HYROX rulebook before calling it an official rules simulation.
