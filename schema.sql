-- Create users table
create table users(
  id serial primary key,
  name varchar(100) not null,
  email varchar(255) not null unique,
  password varchar(255) not null,
  role varchar(20) not null default 'attendee' check (role in ('attendee','organizer')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Create events table
create table events(
  id serial primary key,
  title varchar(150) not null,
  description text not null,
  category varchar(50) not null,
  date timestamptz not null,
  location varchar(150) not null,
  total_seats integer not null check (total_seats > 0),
  available_seats integer not null check (available_seats >= 0 and available_seats <= total_seats),
  price numeric(10,2) not null check (price >= 0),
  organizer_id integer not null references users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Create bookings table
create table bookings(
  id serial primary key,
  event_id integer not null references events(id),
  attendee_id integer not null references users(id),
  tickets_booked integer not null check (tickets_booked >= 1),
  total_price numeric(12,2) not null check (total_price >= 0),
  status varchar(20) not null default 'confirmed' check (status in ('confirmed','cancelled')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Keep updated_at fresh whenever a row changes
create function set_updated_at() returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger users_updated_at before update on users
for each row execute function set_updated_at();

create trigger events_updated_at before update on events
for each row execute function set_updated_at();

create trigger bookings_updated_at before update on bookings
for each row execute function set_updated_at();









