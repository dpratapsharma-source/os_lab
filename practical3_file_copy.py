import os

print("===== PRACTICAL 3: FILE HANDLING SYSTEM CALLS =====")

# Get source and destination file names
source = input("Enter source file name: ")
destination = input("Enter destination file name: ")

try:
    # Open source file for reading
    fd1 = os.open(source, os.O_RDONLY)

    # Create destination file for writing
    fd2 = os.open(destination, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o644)

    # Read data from source and write to destination
    while True:
        data = os.read(fd1, 1024)

        if not data:
            break

        os.write(fd2, data)

    # Close both files
    os.close(fd1)
    os.close(fd2)

    print("File copied successfully!")

except OSError as error:
    print("File operation failed:", error)

print("===== FILE COPY COMPLETED =====")