#!/bin/bash

VM_IP=$1

if [ -z "$VM_IP" ]; then
    echo "Usage: ./health_check.sh <VM_PUBLIC_IP>"
    exit 1
fi

echo "===== HEALTH CHECK ====="

echo "1. Checking SSH..."
nc -z $VM_IP 22
if [ $? -eq 0 ]; then
    echo "SSH Port: OK"
else
    echo "SSH Port: FAILED"
    exit 1
fi

echo "2. Checking Tomcat Port..."
nc -z $VM_IP 8080
if [ $? -eq 0 ]; then
    echo "Tomcat Port: OK"
else
    echo "Tomcat Port: FAILED"
    exit 1
fi

echo "3. Checking Application..."
STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://$VM_IP:8080/devops-e2e-app/hello.jsp)

if [ "$STATUS" == "200" ]; then
    echo "Application: OK"
    echo ""
    echo "SUCCESS"
    exit 0
else
    echo "Application: FAILED (HTTP $STATUS)"
    exit 1
fi
