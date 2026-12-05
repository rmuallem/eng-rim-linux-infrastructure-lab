
# Incident Report - Nginx Service Outage

## Objective

Simulate a web service outage and perform structured
troubleshooting in a Linux lab environment.

## Incident Description

Date: 2026-12-05

The Nginx service was intentionally stopped to simulate
a web server outage.

The website became unavailable.

## 1. Network Connectivity Check

From Windows PowerShell:

    ping 192.168.100.10

Result:
- Server reachable
- 0% packet loss

Basic network connectivity was confirmed.

## 2. Service Status Check

    sudo systemctl status nginx --no-pager

Result:

    Active: inactive (dead)

The Nginx service was not running.

## 3. Port Verification

    sudo ss -tulpn | grep ':80'

Result:

No output was returned.
No service was listening on TCP port 80.

## 4. Log Analysis

    sudo journalctl -u nginx -n 10 --no-pager

Observed events:

- Stopping nginx.service
- Deactivated successfully
- Stopped nginx.service

The logs confirmed a controlled service shutdown.

## 5. Systemd Warning

A warning indicated that the service unit configuration
on disk differed from the version loaded by systemd.

Inspect the service unit:

    sudo systemctl cat nginx

Reload systemd unit definitions:

    sudo systemctl daemon-reload

Result:

The warning disappeared.
The Nginx service remained inactive.

## 6. Configuration Validation

    sudo nginx -t

Result:

- Configuration syntax is OK.
- Configuration test is successful.

## 7. Service Recovery

    sudo systemctl start nginx

Verify service status:

    sudo systemctl status nginx --no-pager

Result:

    Active: active (running)

## 8. Functional Validation

Test the HTTP service locally:

    curl -I http://localhost

Result:

    HTTP/1.1 200 OK

Open the website from the Windows host:

    http://192.168.100.10

Result:

The Eng Rim IT Lab website was accessible again.

## Root Cause

The Nginx service was intentionally stopped as part
of the troubleshooting exercise.

The systemd warning was a separate observation,
not the cause of the simulated outage.

## Lessons Learned

- A reachable server does not guarantee service availability.
- Network connectivity and application availability
  must be checked separately.
- Logs provide useful information about service events.
- Configuration should be validated before service recovery.
- Successful service startup must be followed by
  functional testing.

## Incident Status

Resolved successfully.

Environment: Personal Linux Infrastructure Lab

Author: Rim Muallem
