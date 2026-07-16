#!/usr/bin/bash

iptables -F
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -p tcp --dport 22 -j ACCEPT
iptables -A INPUT -p tcp --dport 80 -s 172.17.0.4 -j ACCEPT
iptables -A INPUT -p tcp --dport 80 -j DROP
iptables -P INPUT DROP
iptables -P FORWARD DROP