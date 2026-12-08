create table if not exists public.jobs (
 id uuid primary key default gen_random_uuid(),
 title text not null check (char_length(title) between 2 and 100),
 company text not null check (char_length(company) between 2 and 100),
 location text not null default 'Remote',
 work_type text not null default 'Hybrid' check (work_type in ('Remote','Hybrid','On-site')),
 salary text,
 tags text[] not null default '{}',
 description text not null,
 created_at timestamptz not null default now()
);
create table if not exists public.applications (
 id uuid primary key default gen_random_uuid(),
 job_id uuid not null references public.jobs(id) on delete cascade,
 applicant_name text not null,
 email text not null,
 portfolio_url text,
 created_at timestamptz not null default now(),
 unique(job_id,email)
);
alter table public.jobs enable row level security;
alter table public.applications enable row level security;
create policy "demo read jobs" on public.jobs for select to anon, authenticated using (true);
create policy "demo add jobs" on public.jobs for insert to anon, authenticated with check (true);
create policy "demo update jobs" on public.jobs for update to anon, authenticated using (true) with check (true);
create policy "demo delete jobs" on public.jobs for delete to anon, authenticated using (true);
create policy "demo read applications" on public.applications for select to anon, authenticated using (true);
create policy "demo add applications" on public.applications for insert to anon, authenticated with check (true);

-- Ensure the browser client has table privileges; RLS policies still control row access.
GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.jobs TO anon, authenticated;
GRANT SELECT, INSERT ON public.applications TO anon, authenticated;
