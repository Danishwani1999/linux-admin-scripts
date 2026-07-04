#!/bin/bash

read -p "Enter the username: " USERNAME

if id "$USERNAME" &>/dev/null; then
    echo "User already exists."
else
    sudo useradd -m "$USERNAME"
    echo "User '$USERNAME' created successfully."
fi
