#!/bin/bash

set -e

echo "Updating packages..."
sudo apt update

echo "Installing Python, pip, and venv..."
sudo apt install -y python3 python3-pip python3-venv

echo "Creating virtual environment..."
python3 -m venv jupyter_env

echo "Activating virtual environment..."
source jupyter_env/bin/activate

echo "Upgrading pip..."
pip install --upgrade pip

echo "Installing JupyterLab..."
pip install jupyterlab

echo ""
echo "Installation completed successfully."
echo ""
echo "Start JupyterLab with:"
echo "source jupyter_env/bin/activate"
echo "jupyter lab"
