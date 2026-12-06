# Backup and Recovery Plan

## Objective

Protect Nginx configuration files and website
content against accidental changes and data loss.

## Backup Scope

- Nginx configuration: /etc/nginx/
- Website content: /var/www/html/

## Implementation Plan

- Create a dedicated backup directory.
- Create compressed backups using tar.
- Include timestamps in backup filenames.
- Verify backup archive contents.
- Restore files to a temporary directory.
- Validate the restored configuration.
- Automate backups using Bash and Cron.

## Testing Plan

- Verify successful backup creation.
- Verify archive integrity.
- Test file recovery.
- Validate Nginx configuration.
- Verify service availability.

## Operational Limitations

- Local backups only.
- No external backup storage.
- No automatic restoration.
- No changes to live configuration during initial testing.

## Project Status

- Planning: Completed
- Manual backup: Completed
- Archive verification: Completed
- Restore test in a separate directory: Successful
- File content comparison: Successful
- Nginx configuration check: Successful
- HTTP connectivity: Verified (200 OK)
- Bash backup script: Implemented and tested
- Automatic backup via Cron: Verified
- Backup schedule: Daily at 02:00
- Backup logging: Verified
- Off-site backup: Not implemented
- Backup retention policy: Planned

Environment: Personal Linux Infrastructure Lab

Author: Rim Muallem
