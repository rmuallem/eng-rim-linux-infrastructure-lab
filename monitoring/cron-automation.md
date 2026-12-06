# Automated Server Monitoring with Cron

## Objective

Automate Linux server health checks using
a Bash script and Cron.

## Monitoring Script

[scripts/health-check.sh](../scripts/health-check.sh)

The script checks:

- Nginx service status
- Root filesystem usage
- Date and time

Results are appended to:

    /home/rim/health-check.log

## Manual Testing

The following tests were completed successfully:

- Bash syntax validation
- Detection of a running Nginx service
- Detection of a stopped Nginx service
- Disk usage reporting
- Timestamp recording
- Log append verification

## Cron Configuration

Check the Cron service:

    systemctl status cron --no-pager

Edit the user crontab:

    crontab -e

Add the following scheduled task:

    */5 * * * * /bin/bash /home/rim/eng-rim-linux-infrastructure-lab/scripts/health-check.sh

The script runs automatically every five minutes
under the user rim.

## Validation

Display scheduled tasks:

    crontab -l

Monitor the log file:

    tail -f ~/health-check.log

Verify Cron execution:

    sudo journalctl -u cron -n 20 --no-pager

## Observed Results

Date: 2026-12-06

- 00:25:01 - Cron execution confirmed
- 00:30:01 - Cron execution confirmed
- Nginx status: RUNNING
- Root filesystem usage: 40%

## Security and Operational Considerations

- No root privileges required for the monitoring script.
- No automatic service restart.
- No system configuration changes.
- Runtime logs are stored outside the Git repository.

## Future Improvements

- Disk usage thresholds
- Automated alerts
- HTTP availability checks
- Log rotation

## Project Status

- Implementation: Completed
- Manual testing: Completed
- Scheduled execution: Verified
- Alerting: Pending

Environment: Personal Linux Infrastructure Lab

Author: Rim Muallem
