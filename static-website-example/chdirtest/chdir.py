#!/usr/bin/env python3

import os
import sys

script_dir = os.path.dirname(os.path.abspath(__file__))
result_path = os.path.join(script_dir, "result.txt")

content_length = int(os.environ.get("CONTENT_LENGTH", 0))
body = sys.stdin.buffer.read(content_length)

with open(result_path, "wb") as file:
    file.write(body)

print("Content-Type: text/plain")
print()
print("Request body successfully saved.")