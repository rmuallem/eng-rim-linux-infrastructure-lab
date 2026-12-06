# Linux Security Hardening

## Objective

Improve the security of the Ubuntu server while
maintaining service availability and remote access.

## Planned Tasks

- Review local users and groups.
- Review sudo privileges.
- Check file and directory permissions.
- Review SSH configuration.
- Review listening network ports.
- Configure and test the firewall (UFW).
- Review security updates.
- Review authentication logs.

## Testing Plan

- Verify SSH connectivity.
- Verify Nginx service availability.
- Verify HTTP connectivity.
- Verify firewall rules.
- Verify monitoring and backup functionality.

## Operational Limitations

- Review existing settings before making changes.
- Avoid unnecessary service interruptions.
- Maintain access through the Hyper-V console.
- Document and test each security change.

## Project Status

- Planning: Completed
- Implementation: Pending
- Testing: Basic security tests completed

## Implementation and Test Results

- User and group auditing: Completed
- Sudo permissions verification: Completed
- SSH key-based authentication: Verified
- SSH password authentication: Disabled and tested
- SSH root login: Disabled
- SSH configuration validation: Successful
- UFW firewall: Enabled
- Default incoming policy: Deny
- Default outgoing policy: Allow
- SSH port 22/TCP: Allowed and tested
- HTTP port 80/TCP: Allowed and tested (200 OK)
- TCP port 8080: Blocked and verified
- Firewall log analysis: Successful
- Firewall startup persistence: Enabled

## Current Status

- SSH hardening: Completed
- Basic firewall hardening: Completed
- Connectivity and security tests: Successful
- Advanced security hardening: Planned

Environment: Personal Linux Infrastructure Lab

Author: Rim Muallem
