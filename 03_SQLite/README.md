# SQLite Login-Event Queries

This folder contains SQL exercises for exploring login-event data with SQLite. The queries summarize login outcomes and investigate failed attempts by account, time, source IP address, and device.

## Files

- `activity2.sql` previews login records and counts total events and events grouped by result.
- `investigation.sql` counts failed attempts by username, lists failed-event details, and retrieves the login histories of accounts with at least one failure.
- `security_events.db` and `security_events_working.db` are the SQLite database files included with the exercises.
- `sqlite3.exe` is the SQLite command-line program.

The queries expect a `login_events` table. From this folder, you can run a query file against a database with, for example, `.\sqlite3.exe security_events.db ".read investigation.sql"`.

## Use of AI

Little AI was used in the creation of the SQLite lab. VS Code autofill/helping tools and Grammarly were used to support the work and rephrase or format the Analysis Report. GeeksforGeeks.com was also used as a resource. AI assistance was used to draft and format this README.
