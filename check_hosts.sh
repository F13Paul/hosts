#!/bin/bash
echo "Verificarea /etc/hosts..."
cat /etc/hosts | while read line; do
	echo "Procesez: $line"
done
