# Setting up AWS EC2 for this project

## Why EC2

When you run this project on your local Linux machine, your system only gets a private IP like 192.168.x.x or 10.x.x.x. This IP is only visible inside your own network. Nobody outside can reach it and Certbot will also fail because it needs to verify your domain over the internet.

AWS EC2 gives you a real public IP that is accessible from anywhere. This is required for nip.io domain to work and for Certbot to issue the SSL certificate.

## Step 1 - Login to AWS

Go to https://aws.amazon.com and login to your account. If you dont have one, create a free tier account.

## Step 2 - Launch an EC2 instance

- Go to EC2 dashboard and click Launch Instance
- Give it a name like nginx-nip-server
- Select Amazon Linux 2 or RHEL as the OS
- Select t2.micro as the instance type, it is free tier eligible
- Create a new key pair, download the .pem file and keep it safe, you will need it to SSH into the server
- Click Launch Instance

## Step 3 - Configure Security Group

This is the most important step. By default EC2 only allows port 22 for SSH. You need to open port 80 and 443 manually otherwise Nginx and Certbot will not work.

Go to your instance, click on the Security tab, click on the Security Group link, then click Edit Inbound Rules and add these rules:

```
Type        Protocol    Port    Source
SSH         TCP         22      My IP
HTTP        TCP         80      Anywhere 0.0.0.0/0
HTTPS       TCP         443     Anywhere 0.0.0.0/0
```

Save the rules.

## Step 4 - Connect to your EC2 instance

On your local machine open terminal and run:

```bash
chmod 400 your-key.pem
ssh -i your-key.pem ec2-user@YOUR_PUBLIC_IP
```

Replace your-key.pem with your actual key file name and YOUR_PUBLIC_IP with the public IP shown in your EC2 dashboard.

## Step 5 - Find your public IP

Once inside the EC2 instance run:

```bash
curl ifconfig.me
```

This gives you your public IP. Use this IP for the nip.io domain and everywhere in the setup.

For example if output is 13.233.100.55 then your domain is:

```
13.233.100.55.nip.io
```

## Step 6 - Follow SETUP.md

Now that your EC2 is running and you have your public IP, follow the full instructions in SETUP.md to install Nginx, configure the domain, generate SSL and verify HTTPS.

## Important notes

- Every time you stop and start your EC2 instance the public IP changes. If that happens you need to update the IP in your Nginx config and rerun Certbot
- To avoid IP changing you can allocate an Elastic IP from AWS and attach it to your instance. Elastic IP stays fixed even after restart.
