
# Nginx Web Server Setup

## Objective

Install, configure, operate and validate an Nginx web server
on Ubuntu Server.

## Environment

- Operating System: Ubuntu Server
- Web Server: Nginx 1.28.3
- Server IP: 192.168.100.10
- Protocol: HTTP
- Port: TCP 80
- Service Management: systemd

## Installation

    sudo apt update
    sudo apt install nginx

## Service Management

Check the service status:

    sudo systemctl status nginx --no-pager

Start the service:

    sudo systemctl start nginx

## Configuration

Main configuration file:

    /etc/nginx/nginx.conf

Web document root:

    /var/www/html/

A custom HTML page was created for the Eng Rim IT Lab.

Validate the Nginx configuration:

    sudo nginx -t

## Process Architecture

Nginx runs with:

- One master process
- Four worker processes

The master process manages the worker processes.
The worker processes handle client requests.

## Network Verification

Check listening ports:

    sudo ss -tulpn | grep ':80'

Test the HTTP service locally:

    curl -I http://localhost

Expected and observed response:

    HTTP/1.1 200 OK

Access from the Windows host:

    http://192.168.100.10

## Log Analysis

View recent service events:

    sudo journalctl -u nginx -n 20 --no-pager

Monitor HTTP requests in real time:

    sudo tail -f /var/log/nginx/access.log

Check recent error log entries:

    sudo tail -n 20 /var/log/nginx/error.log

## Observed HTTP Status Codes

- 200 OK: Successful request
- 304 Not Modified: Cached content is still valid
- 404 Not Found: Requested resource was not found

## Result

- Nginx installed and running successfully.
- Configuration validation successful.
- HTTP access verified locally and from Windows.
- Service processes and listening ports inspected.
- Access logs monitored in real time.

Status: Implemented and tested successfully.

Author: Rim Muallem
