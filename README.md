# Web Hosting using nip.io + Nginx + SSL

## Why this project

When learning DevOps or web hosting, one of the most important things to understand is how HTTPS works, how SSL certificates are issued and how a real domain with SSL looks in a browser. But buying a domain just for testing and learning does not make sense.

This is where nip.io helps. It gives you a free domain based on your public IP so you can test the full HTTPS setup without spending anything.

## What is nip.io

nip.io is a free wildcard DNS service. It converts any IP address into a domain name automatically without any registration or configuration.

For example if your public IP is 13.233.100.55 then your domain becomes:

```
13.233.100.55.nip.io
```

That domain automatically points back to 13.233.100.55. No signup, no DNS changes, nothing. It just works.

## Why we used nip.io here

SSL certificates from Certbot and Lets Encrypt only work with domain names, they do not work with raw IP addresses. So to test HTTPS on a server you need at least some kind of domain pointing to your IP. nip.io solves this for free.

This project lets you:
- See how Nginx serves a website
- Understand how a domain points to a server
- Learn how Certbot issues a free SSL certificate
- See the padlock icon in the browser over HTTPS
- All without buying a domain

## Why AWS EC2 and not your local Linux machine

If you run this on your personal laptop or desktop running Linux, your machine gets a private IP like 192.168.x.x. Private IPs are only accessible inside your home network. Nobody outside can reach your machine and Certbot cannot verify your domain either so SSL generation will fail.

AWS EC2 gives your server a real public IP that is accessible from anywhere in the world. That is why this setup is done on EC2. See AWS.md for full EC2 setup instructions.

## Project Structure

```
web-hosting-nipio-nginx/
├── app/
│   └── index.html and style.css
├── nginx/
│   └── myapp.conf
├── setup.sh
├── .gitignore
├── README.md
├── SETUP.md
└── AWS.md
```

## Stack
- AWS EC2 (RHEL / CentOS / Amazon Linux)
- Nginx
- Certbot / Lets Encrypt
- nip.io

## Limitations
- URL changes if your public IP changes
- Temporary use only, not for production
- Not for production grade domain branding

## Instructions
- Full setup guide: see [SETUP.md](SETUP.md)
- How to launch EC2 for this project: see [AWS.md](AWS.md)
