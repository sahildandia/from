# Student Session Registration

A responsive registration page for Sahil Kumar's student guidance session.

## Stack
- Static HTML/CSS/JavaScript
- Supabase Database + private Storage
- Vercel hosting

## Setup
1. Open Supabase SQL Editor and run `supabase/schema.sql`.
2. In `index.html`, replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY` with your Supabase Project URL and publishable (or legacy anon) key.
3. Push to GitHub. Vercel can deploy this static site with no build command and output directory `.`.

## Data and privacy
- Registrations are inserted into `public.student_registrations`.
- Optional proof files are uploaded to the private `registration-proofs` bucket.
- Anonymous users can submit rows and upload proof files; no anonymous read, update, or delete policy is created.
- Review registrations in Supabase Dashboard > Table Editor.
- Do not put a Supabase service-role key in browser code.

## Notes
Session date, time and meeting link are intentionally not hardcoded; add them to the page after confirming the details.
