# EventHive · Database Design and SQL Queries

PostgreSQL assignment. EventHive is a small event-booking database. Organizers create events, and users book tickets for them.

## Files

- `schema.sql` creates the three tables
- `sample_data.sql` has the test rows from the assignment
- `queries.sql` has the four required queries
- `erd.png` / `erd.svg` is the ER diagram

Run them in this order: `schema.sql`, `sample_data.sql`, `queries.sql`.

## ERD

ERD link: <paste your public ERD link here>

![EventHive ERD](erd.png)

## Tables

**users**: `id` (primary key), `name`, `email` (unique), `password`, `role` (`attendee` by default, or `organizer`), `created_at`, `updated_at`.

**events**: `id` (primary key), `title`, `description`, `category`, `date`, `location`, `total_seats`, `available_seats`, `price`, `organizer_id` (foreign key to `users`), `created_at`, `updated_at`.
- `total_seats` must be more than 0
- `available_seats` must be between 0 and `total_seats`
- `price` must be 0 or more
- `title` is not unique, because two events can have the same title

**bookings**: `id` (primary key), `event_id` (foreign key to `events`), `attendee_id` (foreign key to `users`), `tickets_booked`, `total_price`, `status` (`confirmed` by default, or `cancelled`), `created_at`, `updated_at`.
- `tickets_booked` must be at least 1
- `total_price` must be 0 or more
- A cancelled booking is not deleted. Its status changes to `cancelled`.

## Relationships

| Relationship | Forward | Reverse |
|---|:---:|:---:|
| One user organizes many events (`events.organizer_id`) | 1:N | N:1 |
| One user makes many bookings (`bookings.attendee_id`) | 1:N | N:1 |
| One event has many bookings (`bookings.event_id`) | 1:N | N:1 |

Users and events are also M:N: a user can attend many events and an event can have many attendees. The `bookings` table connects them.

## Design choices

- Each table uses `id serial primary key`, which numbers the rows automatically.
- `email` is `unique` because two users cannot share one email.
- `role` and `status` use `check ... in (...)` so only the allowed values can be saved.
- `total_price` is saved in each booking, so a later price change does not change old bookings.
- `created_at` and `updated_at` default to `now()`. A trigger refreshes `updated_at` whenever a row is updated.
- Passwords are saved as hashes.

## Business rules handled by the application

The tables enforce the rules that a constraint can express: required fields, unique email, allowed `role` and `status` values, positive capacity, seats between 0 and capacity, no negative price, and at least 1 ticket per booking. Three rules are not enforced by the tables and would be done by the booking code in one step:

- reduce `available_seats` when a booking is confirmed, and reject the booking if there are too few seats
- give the seats back when a booking is cancelled
- stop an organizer from booking their own event

## Queries

**Query 1, booking history.** It joins `bookings`, `users` and `events` with `inner join` to show the attendee name and event title for every booking, including cancelled ones. It is sorted by booking id.

**Query 2, events with no bookings.** It uses `not exists` to keep an event only when `bookings` has no row for it. Cancelled bookings still count as history, so event 106 is not listed.

**Query 3, available tech events.** It uses `where` with `and`: category is `tech`, `available_seats > 0`, and `date >= '2027-02-01 09:00:00+06'`. The `>=` includes an event that starts exactly at that time. It is sorted by date, then id.

**Query 4, ticket sales and revenue.** `where` keeps only confirmed bookings, `group by` makes one group per event, and `having count(b.id) > 2` keeps events with more than two confirmed bookings. It uses `count` and `sum`, and is sorted by revenue (highest first), then id.

All four queries were tested on PostgreSQL with the sample data, and the results match the expected output.

## Viva video

Viva video link: <paste your public video link here>
