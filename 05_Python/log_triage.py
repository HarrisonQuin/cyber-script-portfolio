import re
import sqlite3

# Set threshold to 3 for primary run. As well as variables for other file paths.
THRESHOLD = 3
LOG_FILE = "05_Python/security_log.txt"
DB_FILE = "05_Python/login_review.db"

# RegEx pattern to extract username and numeric failed attempt count
pattern = re.compile(r"user=([A-Za-z]+)\s+failed=(\d+)")

#Setting Variables to track valid records, alert count, and records to insert into the database
valid_records = 0
alert_count = 0
records_to_insert = []

print(f"Log Triage Run (Threshold = {THRESHOLD})")

# Part A & B: Read log file, extract fields, and evaluate threshold rule
with open(LOG_FILE, "r", encoding="utf-8") as file:
    for line in file:
        match = pattern.search(line)
        if match:
            username = match.group(1)
            failed_attempts = int(match.group(2))
            valid_records += 1

            if failed_attempts >= THRESHOLD:
                status = "ALERT"
                alert_count += 1
            else:
                status = "NO ALERT"

            print(f"User: {username:<8} | Failed: {failed_attempts} | Status: {status}")
            records_to_insert.append((username, failed_attempts, status))
        else:
            print("Skipped malformed record")
#Final Print statement to summarize the results of the log triage in terminal
print(f"\nTotals -> Valid records: {valid_records} | Alerts flagged: {alert_count}")

# Part C: Create and populate the SQLite database
conn = sqlite3.connect(DB_FILE)
cursor = conn.cursor()

# Drop and recreate the table so repeated test runs do not duplicate data
cursor.execute("DROP TABLE IF EXISTS login_results")
cursor.execute("""
    CREATE TABLE login_results (
        username TEXT,
        failed_attempts INTEGER,
        status TEXT
    )
""")

# Insert valid records using parameterized placeholders (?)
for record in records_to_insert:
    cursor.execute(
        "INSERT INTO login_results (username, failed_attempts, status) VALUES (?, ?, ?)",
        record,
    )

conn.commit()

# Part D: Query and verify ALERT records
print("\nSQLite Query Results (status = 'ALERT')")
cursor.execute(
    "SELECT username, failed_attempts, status FROM login_results WHERE status = 'ALERT'"
)
alert_rows = cursor.fetchall()

for row in alert_rows:
    print(row)

cursor.execute("SELECT COUNT(*) FROM login_results")
total_db_rows = cursor.fetchone()[0]
print(
    f"\nDB Verification -> Total rows: {total_db_rows} | Flagged accounts: {len(alert_rows)}"
)

conn.close()