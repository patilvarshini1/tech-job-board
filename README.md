# NextRole — Tech Job Board & Candidate Portal

A full-stack assignment project built with React, Vite and Supabase (PostgreSQL).

## Features
Employer job posting form; searchable job directory; Remote/Hybrid/On-site filters; skill tags; candidate application form; duplicate application prevention per job/email; persistent PostgreSQL storage.

## Local setup
1. Install Node.js 20+.
2. Create a Supabase project at https://supabase.com/dashboard.
3. Open Supabase **SQL Editor**, paste and run `supabase/schema.sql`.
4. In Supabase **Project Settings → API**, copy the Project URL and `anon` / publishable key.
5. Copy `.env.example` to `.env` and fill in the two values.
6. Run:
   ```bash
   npm install
   npm run dev
   ```
7. Open the local URL printed by Vite.

## Database
The PostgreSQL schema is in `supabase/schema.sql`. The demo policies intentionally allow anonymous read/write so a reviewer can test the assignment without creating accounts. This is suitable only for a classroom demo with non-sensitive data. For production, add Supabase Auth and restrict each row by `auth.uid()`.

## Deployment
### GitHub
Create a new empty GitHub repository. From this project folder:
```bash
git init
git add .
git commit -m "Initial full-stack app"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
git push -u origin main
```
### Vercel
1. Sign in at https://vercel.com and import the GitHub repository.
2. Framework preset: Vite. Build command: `npm run build`. Output directory: `dist`.
3. Add environment variables `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` using the same values as `.env`.
4. Deploy. Open the generated URL and test the app.
5. Do not commit `.env`. It is ignored by `.gitignore`.

## Test checklist
- Add a record and refresh the page; it should remain.
- Edit/update a record.
- Delete a record.
- Test required-field validation.
- Test search/filter (where available).
- Test on a narrow mobile viewport.
