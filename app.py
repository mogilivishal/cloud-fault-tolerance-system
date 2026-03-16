import time
import os

print("Starting Fault-Tolerant Application Simulator...")

# Simulate application doing work
while True:
    print("Application is running normally...")
    
    # Simulate a random crash 
    # (in a real app, this would be an unexpected exception)
    time.sleep(5)
