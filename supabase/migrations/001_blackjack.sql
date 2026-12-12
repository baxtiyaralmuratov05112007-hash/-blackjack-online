-- Blackjack tables use bj_ prefix; existing BAO tables are untouched.
create table if not exists public.bj_rooms (
 id uuid primary key default gen_random_uuid(),
 code text not null unique check (code ~ '^[A-Z0-9]{6}$'),
 host_token_hash text not null,
 visibility text not null default 'private' check (visibility in ('private','public')),
 status text not null default 'waiting' check (status in ('waiting','playing','finished')),
 max_players integer not null default 6 check (max_players between 2 and 6),
 round_no integer not null default 0,
 shoe jsonb not null default '[]'::jsonb,
 dealer_cards jsonb not null default '[]'::jsonb,
 dealer_revealed boolean not null default false,
 current_turn integer not null default 0,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table if not exists public.bj_players (
 id uuid primary key default gen_random_uuid(),
 room_id uuid not null references public.bj_rooms(id) on delete cascade,
 display_name text not null check (char_length(display_name) between 1 and 24),
 token_hash text not null,
 seat integer not null check (seat between 1 and 6),
 cards jsonb not null default '[]'::jsonb,
 player_status text not null default 'waiting' check (player_status in ('waiting','playing','stand','bust','blackjack','win','lose','push')),
 joined_at timestamptz not null default now(),
 unique(room_id,seat),
 unique(room_id,display_name)
);
create index if not exists bj_players_room_seat_idx on public.bj_players(room_id,seat);
create index if not exists bj_rooms_visibility_status_idx on public.bj_rooms(visibility,status,created_at desc);
alter table public.bj_rooms enable row level security;
alter table public.bj_players enable row level security;
revoke all on public.bj_rooms from anon,authenticated;
revoke all on public.bj_players from anon,authenticated;
