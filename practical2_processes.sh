echo "===== PRACTICAL 2: PROCESS COMMANDS ====="

# 1. Display current processes
echo "1. PS COMMAND"
ps

# 2. Display all processes
echo "2. PS -EF COMMAND"
ps -ef

# 3. Display process information
echo "3. PROCESS STATUS"
ps aux | head -n 10

# 4. Display process monitoring tool
echo "4. TOP COMMAND"
echo "Run top separately in the terminal to monitor processes."

# 5. Create a background process
echo "5. BACKGROUND PROCESS"
sleep 300 &
process_id=$!
echo "Background process ID: $process_id"

# 6. Display background jobs
echo "6. JOBS COMMAND"
jobs

# 7. Bring process to foreground and background
echo "7. BG AND FG COMMANDS"
echo "Use bg and fg separately in the terminal."

# 8. Terminate the process
echo "8. KILL COMMAND"
kill "$process_id"
echo "Process terminated."

echo "===== PRACTICAL 2 PROCESS COMMANDS COMPLETED ====="