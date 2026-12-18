-- GLAM Slim Journey — Supabase setup
-- Supabase Dashboard → SQL Editor တွင် ဤ file တစ်ခုလုံးကို paste လုပ်ပြီး Run ပါ။

-- 1) Tables
create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  name text not null,
  phone text not null,
  gender text,
  age int,
  height_ft numeric,
  height_in numeric,
  weight_lb numeric,
  bmi numeric,
  goal_lb_band text,
  timeline text,
  lifestyle text,
  exercise text,
  previous_attempts text[] default '{}',
  injection_used boolean default false,
  injection_type text,
  last_dose text,
  injection_when text,
  injection_stopped text,
  health_flags text[] default '{}',
  recommended_tier text
);

create table if not exists public.bookings (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  lead_id uuid not null references public.leads(id) on delete cascade,
  booking_date date not null,
  time_slot text not null,
  status text not null default 'Pending',
  reference text not null
);

-- တစ်ချိန်တည်းတွင် Booking နှစ်ခု မဝင်စေရန် (Cancelled မဟုတ်သည့် Slot တစ်ခုလျှင် တစ်ဦးသာ)
create unique index if not exists bookings_one_per_slot
  on public.bookings (booking_date, time_slot)
  where status <> 'Cancelled';

-- 2) Table privileges (PostgREST အတွက် လိုအပ်ပါသည်)
grant insert on public.leads to anon;
grant insert on public.bookings to anon;
grant select, insert, update, delete on public.leads to authenticated;
grant select, insert, update, delete on public.bookings to authenticated;

-- 3) Row Level Security
alter table public.leads enable row level security;
alter table public.bookings enable row level security;

-- Customer (anon) သည် Lead နှင့် Booking အသစ် တင်နိုင်သည်
create policy "anon insert leads" on public.leads
  for insert to anon with check (true);
create policy "anon insert bookings" on public.bookings
  for insert to anon with check (true);

-- Admin (authenticated) သည် အားလုံးကို ကြည့်/ပြင်/ဖျက် နိုင်သည်
create policy "admin all leads" on public.leads
  for all to authenticated using (true) with check (true);
create policy "admin all bookings" on public.bookings
  for all to authenticated using (true) with check (true);

-- 3) Slot availability view (Customer သည် ပြည့်နေသည့် အချိန်များကိုသာ မြင်ရသည် — Customer Data မပါပါ)
create or replace view public.slot_availability as
  select booking_date, time_slot
  from public.bookings
  where status <> 'Cancelled';

grant select on public.slot_availability to anon, authenticated;

-- 4) Admin အကောင့် ဖန်တီးရန် (SQL မဟုတ်ပါ — Dashboard တွင် လုပ်ပါ)
-- Supabase Dashboard → Authentication → Users → "Add user" → Clinic သုံးမည့် Email + Password ဖြင့် Admin အကောင့် ဖန်တီးပါ။
-- ထို့နောက် Website ၏ #/admin တွင် ထို Email/Password ဖြင့် Login ဝင်ပါ။
