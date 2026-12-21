
#!/bin/bash

read -r CPU_usage MEM_free MEM_used <<< $(top -b -n 1 | awk '/%Cpu/ {cpu=$8} /MiB Mem/ {mem_used=$8/$4} /MiB Mem/ {mem_free=($4-$8)/$4} END {print int(100-cpu), int(mem_free*100), int(mem_used*100)}')
TOP_CPU=$(top -b -n 1 -o %CPU | awk 'NR>=8 && NR<=12 {print $12, $9}')
TOP_MEM=$(top -b -n 1 -o %MEM | awk 'NR>=8 && NR<=12 {print $12, $10}')
read -r Disk_used Disk_available <<< $(df -h / | awk 'END {print $3, $4}')
echo "Использовано CPU = $CPU_usage%" 
echo "Топ 5 процессов по CPU:"
echo "$TOP_CPU"
echo "Свободно памяти = $MEM_free%" 
echo "Используется памяти = $MEM_used%"
echo "Топ 5 процессов по занятой памяти:"
echo "$TOP_MEM"
echo "Места на диске занято = $Disk_used"
echo "Места на диске свободно = $Disk_available"
