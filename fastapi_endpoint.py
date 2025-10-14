from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/")
def create_item():
    # Generate a random filename
    random_filename = f"file_{uuid.uuid4().hex}.py"
    
    # Content for the new file
    file_content = '''# This is a randomly generated Python file.
print("Hello from the randomly generated file!")'''

    # Write the content to the new file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    return {"message": "POST request received", "file_created": random_filename}
