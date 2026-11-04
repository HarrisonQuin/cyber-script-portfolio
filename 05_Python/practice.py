# My first (In grad school) Python script

print("Hello, World!")
print("Python is working!")

temp = "Hellol"
num = (5 + 13 - 4) * 12
print(temp)
print(num)

import sys
print(sys.version)
print("Interpreter is working!")


print(2+2)
print("2+2")

#Variables store named information
username = "Harrison"
login_attempts = 2
print(username)
print(login_attempts)\



#username = input("Enter your username: ")
#attempts = int(input("Enter your number of login attempts: "))
#if attempts >= 3:
#    print("Alert! Alert!")
#else:
#    print("Welcome back, " + username + "!")

users = ["Alice", "Bob", "Charlie", "Harrison"]
for user in users:
    print("Checking account:", user)
#print(users)
#print(users[3])

records = [{"username": "Alice", "failed_attempts": 0},
{"username": "Bob", "failed_attempts": 3}]
for record in records:
    print(record["username"],record["failed_attempts"])