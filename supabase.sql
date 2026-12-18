-- NOTXX payments table, same shape as your OPAI manual_payments table.
-- Run in a NEW Supabase project (SQL Editor > New query > Run).

create table manual_payments(
  id uuid primary key default gen_random_uuid(),
  user_id uuid,                                -- empty: NOTXX customers are guests
  order_id text unique not null,               -- ND-2026-XXXXXX
  plan varchar not null,                       -- what was bought, e.g. "Spotify Premium x1"
  amount_inr integer not null,
  payee varchar,                               -- UPI ID the customer paid to
  utr text unique,                             -- 12-digit transaction ID, one use only
  status varchar not null default 'pending',   -- pending | checking | paid | rejected
  verified boolean generated always as (status = 'paid') stored,  -- true only when paid
  items jsonb,
  created_at timestamptz default now()
);

alter table manual_payments enable row level security;

-- visitors can only add NEW pending rows. They cannot read or edit rows.
create policy "place orders" on manual_payments for insert to anon
  with check (status = 'pending' and utr is null);

create function order_status(oid text) returns text
  language sql security definer set search_path = public
  as $$ select status from manual_payments where order_id = oid $$;
grant execute on function order_status(text) to anon;

create function submit_utr(oid text, u text) returns void
  language sql security definer set search_path = public
  as $$ update manual_payments set utr = u, status = 'checking'
        where order_id = oid and status = 'pending' $$;
grant execute on function submit_utr(text, text) to anon;

-- YOU: open Table Editor > manual_payments, match amount + UTR in your bank app,
-- then change status to 'paid' (verified becomes true) or 'rejected'.

-- FIX for "401" errors when saving orders (safe to run again):
grant usage on schema public to anon;
grant insert on public.manual_payments to anon;
drop policy if exists "place orders" on manual_payments;
create policy "place orders" on manual_payments for insert to anon
  with check (status = 'pending' and utr is null);
