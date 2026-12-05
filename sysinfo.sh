
#!/bin/bash

echo "===== SYSTEM INFORMATION ====="
echo "Username: $(whoami)"
echo "Date: $(date)"
echo "Operating System:"
uname -a

echo "===== DISK SPACE ====="
df -h

echo "===== MEMORY INFORMATION ====="
free -h
