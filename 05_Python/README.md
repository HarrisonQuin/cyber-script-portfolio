# Python Scripting and Log Triage

This folder introduces Python fundamentals and applies them to a small security-log triage exercise. The triage script extracts usernames and failed-login counts from a text log, flags records that meet a threshold, and stores and verifies its results in SQLite.

## Files

- `practice.py` demonstrates basic output, variables, arithmetic, interpreter information, lists, and iterating through records.
- `log_triage.py` parses `security_log.txt`, reports accounts with at least three failed attempts, and writes the results to `login_review.db`.
- `security_log.txt` contains the input records for the triage exercise.
- `login_review.db` is the SQLite database used to store triage results.

From the repository root, run the exercise with `python 05_Python/log_triage.py`. It expects the input and database paths used in the script to be available from that working directory.

## Use of AI

Little AI was used in the creation of the Python lab. VS Code autofill/helping tools and Grammarly were used to support the work and rephrase or format the Analysis Report. GeeksforGeeks.com was also used as a resource. AI assistance was used to draft and format this README.
