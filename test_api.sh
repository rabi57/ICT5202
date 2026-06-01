#!/bin/bash
# ============================================================
# YOLOv5 Setup Script for EC2 Ubuntu 22.04
# ITC5205 Assignment 2 - Rabi Adhikari
# ============================================================

echo "=========================================="
echo " YOLOv5 EC2 Setup Script"
echo " ITC5205 - Rabi Adhikari"
echo "=========================================="

# Step 1: Update system
echo "[1/7] Updating system packages..."
sudo apt update && sudo apt upgrade -y

# Step 2: Install dependencies
echo "[2/7] Installing system dependencies..."
sudo apt install python3-pip python3-venv git libgl1 awscli -y

# Step 3: Clone YOLOv5
echo "[3/7] Cloning YOLOv5 repository..."
cd ~
git clone https://github.com/ultralytics/yolov5
cd yolov5

# Step 4: Create virtual environment
echo "[4/7] Creating Python virtual environment..."
cd ~
python3 -m venv yolov5-env
source yolov5-env/bin/activate

# Step 5: Install PyTorch (CPU only)
echo "[5/7] Installing PyTorch (CPU version)..."
pip install --no-cache-dir torch torchvision --index-url https://download.pytorch.org/whl/cpu

# Step 6: Install YOLOv5 requirements
echo "[6/7] Installing YOLOv5 requirements..."
cd ~/yolov5
pip install --no-cache-dir -r requirements.txt
pip install --no-cache-dir ultralytics pandas tqdm seaborn gitpython tensorboard thop

# Step 7: Test YOLOv5
echo "[7/7] Testing YOLOv5 installation..."
python3 detect.py --weights yolov5s.pt --source data/images/bus.jpg

echo "=========================================="
echo " Setup Complete!"
echo " YOLOv5 is ready to use."
echo "=========================================="
