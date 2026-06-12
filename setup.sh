#!/bin/bash

echo "Installing Nginx..."
sudo yum install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx

echo "Setting up website files..."
sudo mkdir -p /var/www/myapp
sudo cp -r app/* /var/www/myapp/

echo "Configuring Nginx..."
sudo cp nginx/myapp.conf /etc/nginx/conf.d/myapp.conf
sudo nginx -t
sudo systemctl reload nginx

echo "Installing Certbot..."
sudo yum install epel-release -y
sudo yum install certbot python3-certbot-nginx -y

echo "All done! Now run:"
echo "sudo certbot --nginx -d YOUR_IP.nip.io"
