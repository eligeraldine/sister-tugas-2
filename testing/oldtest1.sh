#!/bin/bash
#

# Single PUT to node 1
python3 ./kvclient.py --nodes 192.168.122.146:5000,192.168.122.145:5001,192.168.122.48:5002,192.168.122.59:5003,192.168.122.126:5004 cmd --node 0  "PUT color blue"


# GET from node 2
python3 ./kvclient.py  --nodes 192.168.122.146:5000,192.168.122.145:5001,192.168.122.48:5002,192.168.122.59:5003,192.168.122.126:5004 cmd --node 1   "GET color"


# Race two writers (great for no-mutex demo)
python3 ./kvclient.py --nodes 192.168.122.146:5000,192.168.122.145:5001,192.168.122.48:5002,192.168.122.59:5003,192.168.122.126:5004 race  "PUT color blue" "PUT color red"


# Read the key from ALL nodes after the race
python3 ./kvclient.py --nodes 192.168.122.146:5000,192.168.122.145:5001,192.168.122.48:5002,192.168.122.59:5003,192.168.122.126:5004  getall color




