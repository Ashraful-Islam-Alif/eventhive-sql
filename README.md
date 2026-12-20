# EventHive · Database Design and SQL Queries

PostgreSQL assignment. EventHive is a small event-booking database. Organizers create events, and users book tickets for them.

## Files

- `schema.sql` creates the three tables
- `sample_data.sql` has the test rows from the assignment
- `queries.sql` has the four required queries
- `erd.png` / `erd.svg` is the ER diagram

Run them in this order: `schema.sql`, `sample_data.sql`, `queries.sql`.

## ERD

ERD link: (https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&target=blank&highlight=0000ff&edit=_blank&layers=1&nav=1&title=erd%20(2).drawio&dark=auto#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)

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

Viva video link: https://drive.google.com/drive/folders/1WXEwb4b30H_Iqc4Qj1c-8KPBQZpJriuZ?usp=sharing
