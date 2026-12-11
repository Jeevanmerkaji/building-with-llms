import sys

numbers = [float(arg) for arg in sys.argv[1:]]

print(f"Count: {len(numbers)}")
print(f"Sum: {sum(numbers)}")
print(f"Average: {sum(numbers) / len(numbers)}")
print(f"Min: {min(numbers)}")
print(f"Max: {max(numbers)}")
