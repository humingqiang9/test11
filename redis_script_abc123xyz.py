import redis
import random
import string

# Connect to Redis server
r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)

# Generate a random key
random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8))

# Set a value for the random key
random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8))
r.set(random_key, random_value)

print(f"Set key '{random_key}' with value '{random_value}' in Redis.")