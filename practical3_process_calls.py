import os
import sys

print("===== PRACTICAL 3: PROCESS SYSTEM CALLS =====")
print(f"[Parent] PID: {os.getpid()}, Parent PID (PPID): {os.getppid()}")

pid = os.fork()

if pid < 0:
    print("Fork failed!", file=sys.stderr)
    sys.exit(1)

elif pid == 0:
    # Child process
    print(f"[Child]  PID: {os.getpid()}, Parent PID (PPID): {os.getppid()}")
    print("[Child]  Replacing process image with 'ls -l' using execvp()...")
    # exec() replaces the current child process with a new command
    os.execvp("ls", ["ls", "-l"])

else:
    # Parent process
    print(f"[Parent] Created child with PID: {pid}")
    waited_pid, status = os.wait()
    exit_code = os.waitstatus_to_exitcode(status)
    print(f"[Parent] Child PID {waited_pid} finished with exit code {exit_code}")

print("===== PROCESS SYSTEM CALLS COMPLETED =====")