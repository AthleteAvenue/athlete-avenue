create table public.opportunities (
 id uuid primary key default gen_random_uuid(),
 name text not null check (length(name) between 1 and 200),
 sport text not null, type text not null, city text not null,
 region text not null check (region in ('Northern Illinois','Central Illinois','Southern Illinois')),
 date date not null, "end" date check ("end" >= date),
 min integer not null check (min between 1 and 18),
 max integer not null check (max between min and 18),
 price numeric(10,2) not null check (price >= 0),
 url text check (url ~* '^https?://'), organizer text not null,
 status text not null default 'pending' check (status in ('pending','approved','rejected')),
 created_at timestamptz not null default now()
);
alter table public.opportunities enable row level security;
revoke all on public.opportunities from anon, authenticated;
grant select on public.opportunities to anon, authenticated;
grant insert (name,sport,type,city,region,date,"end",min,max,price,url,organizer) on public.opportunities to anon, authenticated;
create policy "Public approved listings" on public.opportunities for select to anon, authenticated using (status = 'approved');
create policy "Public pending submissions" on public.opportunities for insert to anon, authenticated with check (status = 'pending');
