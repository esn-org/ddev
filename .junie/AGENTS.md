# Development Guide for esn-ddev

This document provides technical details for developers working on the `esn-ddev` add-on.

## Build & Configuration Instructions

The project follows the standard DDEV add-on structure.

### Local Installation for Development
To test changes locally without pushing to a repository, use the following command from a DDEV project directory:
```bash
ddev add-on get /path/to/esn-ddev
```

### Configuration
During installation, a `.ddev/.env.esn` file is automatically created if it doesn't exist. This file manages environment variables specific to this add-on's functionality (e.g., remote database and file syncing).

Variables included in `.env.esn`:
- `DDEV_UPSTREAM_PROVIDER`: Set to `cpanel` by default.
- `REMOTE_SSH_USER`: SSH username for the remote server.
- `REMOTE_SSH_SERVER`: SSH server hostname.

## Testing Information

### Running Tests
The project uses [Bats (Bash Automated Testing System)](https://bats-core.readthedocs.io/) for testing. 

1. **Prerequisites**: Install `bats-core` and recommended libraries: `bats-assert`, `bats-file`, `bats-support`.
2. **Execution**: Run bats from the project root:
   ```bash
   bats tests/test.bats
   ```

### Adding New Tests
- New tests should be added to the `tests/` directory with a `.bats` extension.
- Use `setup()` and `teardown()` to manage temporary DDEV projects for isolation.
- Refer to `tests/test.bats` for a working example of an installation test.

### Test Example (`tests/test.bats`)
The current test suite verifies that:
- The add-on installs correctly via `ddev add-on get`.
- All required project files (commands, providers, configs) are placed in the target `.ddev` directory.
- The `.env.esn` file is generated with correct initial values.

## Additional Development Information

### Project Components
- **Host Commands**: Located in `commands/host/`. These are executed on the host machine using `ddev <command>`.
- **Custom Providers**: Located in `providers/`. Used for `ddev pull` operations (e.g., `cpanel.yaml`).
- **PHP Settings**: `settings.local.devmode.php` and `settings.local.perfmode.php` provide environment-specific overrides for PHP/CMS configurations.
- **Config Overrides**: `config.esn.yaml` adds specific DDEV configuration for the project.

### Code Style
- **Bash Scripts**: Follow `set -euo pipefail` for robustness. Use `ddev-generated` header for files intended to be managed by the add-on system.
- **YAML**: Standard 2-space indentation for `install.yaml` and provider files.
- **DDEV Commands**: Keep host commands modular and documented with `## Description` and `## Usage` headers so they appear correctly in `ddev -h`.
