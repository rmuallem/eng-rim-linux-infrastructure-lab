# Automated Server Alerting

## Objective

Extend the existing Bash monitoring script
with automated local alerts.

## Alert Rules

### Nginx Service

- Running: OK
- Not running: CRITICAL

### Disk Usage

- Below 80%: OK
- 80% or higher: WARNING

## Planned Implementation

Extend the existing script:

    scripts/health-check.sh

Use Bash conditional statements to detect
service failures and high disk usage.

Record alerts with date and time in:

    /home/rim/alerts.log

## Scheduled Execution

Continue using the existing Cron Job.

Monitoring interval: 5 minutes.

## Testing Plan

- Verify normal service operation.
- Simulate an Nginx service outage.
- Verify CRITICAL alert generation.
- Test the disk usage threshold safely.
- Verify WARNING alert generation.
- Verify automatic execution through Cron.

## Operational Limitations

- Local alerts only.
- No email notifications.
- No automatic service restart.
- No automatic system configuration changes.

## Project Status

- Planning: Completed
- Implementation: Completed
- Manual testing: Completed
- CRITICAL alert: Verified
- WARNING alert: Verified
- Scheduled alert generation via Cron: Verified
- Disk usage threshold: 80%

Environment: Personal Linux Infrastructure Lab

Author: Rim Muallem
