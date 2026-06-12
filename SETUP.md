# Setup Instructions

## Prerequisites
- Linux server (RHEL / CentOS / Amazon Linux)
- A public IP address (example: 13.233.100.55)
- Ports 80 and 443 open in your firewall or security group

## Step 1 - Clone the repo

```bash
git clone https://github.com/YOUR_USERNAME/web-hosting-nipio-nginx.git
cd web-hosting-nipio-nginx
```

## Step 2 - Install Nginx

```bash
sudo yum install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx
```

## Step 3 - Move the frontend file

```bash
sudo mkdir -p /var/www/myapp
sudo cp -r app/* /var/www/myapp/
```

## Step 4 - Set your IP in the Nginx config

Replace YOUR_IP with your actual public IP:

```bash
sed -i 's/YOUR_IP/13.233.100.55/g' nginx/myapp.conf
```

Copy the config to Nginx conf.d folder so system reads it:

```bash
sudo cp nginx/myapp.conf /etc/nginx/conf.d/myapp.conf
```

Nginx automatically reads every .conf file inside /etc/nginx/conf.d/ folder so your myapp.conf will be picked up without touching the original nginx.conf file. Both files work together, original nginx.conf handles the main server settings and your myapp.conf handles your app specifically.

Test the config has no errors:

```bash
sudo nginx -t
```

Reload Nginx:

```bash
sudo systemctl reload nginx
```

Test HTTP is working in browser:

```
http://13.233.100.55.nip.io
```

## Step 5 - Install Certbot

```bash
sudo yum install epel-release -y
sudo yum install certbot python3-certbot-nginx -y
```

## Step 6 - Open firewall ports

Before generating SSL, make sure ports 80 and 443 are open otherwise Certbot will fail to verify your domain:

```bash
sudo firewall-cmd --add-service=http --permanent
sudo firewall-cmd --add-service=https --permanent
sudo firewall-cmd --reload
```

Verify ports are open:

```bash
sudo firewall-cmd --list-all
```

You should see http and https listed under services.

## Step 7 - Generate SSL certificate

```bash
sudo certbot --nginx -d 13.233.100.55.nip.io
```

Certbot will ask you:
- Enter your email address
- Accept the terms of service by typing A
- Type 2 to enable redirect from HTTP to HTTPS

After this Certbot will automatically find your myapp.conf file inside /etc/nginx/conf.d/ and add the SSL certificate paths into it. Your myapp.conf will be updated to look like this:

```nginx
server {
    listen 80;
    server_name 13.233.100.55.nip.io;
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl;
    server_name 13.233.100.55.nip.io;

    ssl_certificate /etc/letsencrypt/live/13.233.100.55.nip.io/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/13.233.100.55.nip.io/privkey.pem;

    root /var/www/myapp;
    index index.html;
}
```

Certbot writes those two ssl_certificate lines automatically. You do not need to add them manually.

To confirm Certbot updated your config correctly run:

```bash
sudo cat /etc/nginx/conf.d/myapp.conf
```

You should see ssl_certificate and ssl_certificate_key lines pointing to /etc/letsencrypt/live/YOUR_IP.nip.io/

Test config again after SSL is added:

```bash
sudo nginx -t
```

Reload Nginx:

```bash
sudo systemctl reload nginx
```

## Step 8 - Verify HTTPS is working

Open in browser:

```
https://13.233.100.55.nip.io
```

You should see the padlock icon in the browser and your page loading over HTTPS.

## Step 9 - Auto renewal

SSL certificates from Lets Encrypt expire every 90 days. Test the auto renewal is working:

```bash
sudo certbot renew --dry-run
```

If no errors show, renewal will happen automatically before expiry.
