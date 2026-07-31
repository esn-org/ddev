# DDEV ESN Tools
**Highly opinionated** set of configs and commands used by ESN in our 
DDEV workflow.

> [!NOTE]
> **This is an ESN tool!**  
> 3rd party developers and agencies are encouraged to take what they need
> and re-use rather than using the add-on directly.  
> Rapid prototyping and our workflows will not be compatible with yours.  
> Feature requests that you consider important _might_ not be accepted.

## Installation and Updating

1. `ddev add-on get esn/esn-ddev`
2. `git commit -m 'Add esn/esn-ddev addon'`

## Features

- Provides **host** commands:
- - [`devmode [on|off]`](commands/host/devmode): Adds custom settings.local.php file and allows easy toggle between production and development mode
- - [`loghound`](commands/host/loghound): Fast offline Apache access log forensics (5xx, botnets, floods, crawlers, spikes)
- - [`remote-db`](commands/host/remote-db): Get latest DB from remote site
- - [`remote-files`](commands/host/remote-files): Sync files from remote site
- - [`tests`](commands/host/tests): Informs about available tests for current project
- - [`upsun-download-access-log.sh`](commands/host/upsun-download-access-log.sh): Download access logs from Upsun
- - [`upsun-log-checker-goaccess.sh`](commands/host/upsun-log-checker-goaccess.sh): Analyze logs using GoAccess
- [Automatically ignores configuration for development modules](settings.local.devmode.php)

## Configuration

During installation, a `.ddev/.env.esn` file is automatically created if it doesn't exist. This file manages environment variables specific to this add-on's functionality.

Variables included in `.env.esn`:
- `DDEV_UPSTREAM_PROVIDER`: Set to `cpanel` by default.
- `REMOTE_SSH_USER`: SSH username for the remote server.
- `REMOTE_SSH_SERVER`: SSH server hostname.

## Automated Tests for a Project

Use `ddev tests` to see what test suites are available for each project.
