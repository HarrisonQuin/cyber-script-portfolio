# Reflection

This document includes my reflections on the CYGR 502 topics and what I learned while practicing each tool.

## CMD

I had used CMD before, but this class helped me discover more ways to use it. I practiced automating file and folder tasks with batch files, including creating folders, copying and moving files, and renaming them. I also used commands like `dir` and `findstr` to inspect folders and search text. Redirecting command output into files showed me how to save results, and how using `>` versus `>>` changes whether a file is replaced or appended to.

## Regular expressions

I learned to use patterns to search for text, including words at the beginning or end of a line and groups of characters such as digits. Practicing with `findstr` on the sample animal, code, and joke files helped me see how regular expressions can make searches more specific than looking for a single exact word. It was useful to try different patterns and see which lines matched.

## SQLite

Since I earned a data certificate during undergrad, working with SQLite was a useful review. It was nice to revisit SQL in the context of the other scripting languages and use queries to summarize and investigate login events. I practiced counting records, grouping results by login outcome, and filtering for failed attempts. Sorting and reviewing the related usernames, times, IP addresses, and devices showed how queries can help find patterns in a dataset.

## PowerShell

I practiced using cmdlets, variables, and pipelines to inspect system information and organize files. For example, I used filtering and selection with process information, and created a set of folders to sort sample evidence files. I also used checks to count and verify files after organizing them. These exercises showed how PowerShell can combine administration tasks with scripting and how commands can pass structured results through a pipeline.

## Python

I already knew Python well, so this section was good review. It was also helpful to think about Python in the context of the other languages and use it to process log data and work with SQLite. Especially with ReGex I was finding new ways to automate code that normally would take extra steps.

## Bash and Linux

I had used Linux during undergrad, but this class introduced me to more ways to work with it. I practiced navigating directories and using commands such as `grep` and `wc` to search authentication logs and count matching entries. I also used redirection to save a system snapshot and practiced making a script executable and running it. The triage script brought these ideas together by collecting basic system information and showing recent authentication failures from a log.
