#!/usr/bin/env bats

setup() {
    set -eu -o pipefail
    export GITHUB_REPO=esn/esn-ddev
    # Load libraries if available
    TEST_BREW_PREFIX="$(brew --prefix 2>/dev/null || true)"
    export BATS_LIB_PATH="${BATS_LIB_PATH:-}:${TEST_BREW_PREFIX}/lib:/usr/lib/bats"
    
    # Try to load libraries, but don't fail if they are missing for this demo
    load_lib() {
        if bats_load_library "$1" 2>/dev/null; then
            return 0
        fi
        return 0
    }
    load_lib bats-assert
    load_lib bats-file
    load_lib bats-support

    export DIR="$(cd "$(dirname "${BATS_TEST_FILENAME}")/.." >/dev/null 2>&1 && pwd)"
    export PROJNAME="test-esn-ddev"
    
    # Create temp dir in home if possible, else /tmp
    if [ -d "${HOME}" ]; then
        mkdir -p "${HOME}/tmp"
        export TESTDIR="$(mktemp -d "${HOME}/tmp/${PROJNAME}.XXXXXX")"
    else
        export TESTDIR="$(mktemp -d "/tmp/${PROJNAME}.XXXXXX")"
    fi

    export DDEV_NONINTERACTIVE=true
    export DDEV_NO_INSTRUMENTATION=true
    
    cd "${TESTDIR}"
    ddev config --project-name="${PROJNAME}" --project-type=php
}

teardown() {
    set -eu -o pipefail
    ddev delete -Oy "${PROJNAME}" >/dev/null 2>&1 || true
    [ "${TESTDIR}" != "" ] && rm -rf "${TESTDIR}"
}

@test "install from directory" {
    set -eu -o pipefail
    # Run the installation
    run ddev add-on get "${DIR}"
    [ "$status" -eq 0 ]

    # Check that files were copied
    [ -f .ddev/phpcs.xml.dist ]
    [ -f phpcs.xml.dist ]
    [ -f .ddev/config.esn.yaml ]
    [ -f .ddev/settings.local.devmode.php ]
    [ -f .ddev/settings.local.perfmode.php ]
    [ -d .ddev/providers ]
    [ -f .ddev/providers/cpanel.yaml ]
    [ -d .ddev/commands/host ]
    [ -f .ddev/commands/host/devmode ]
    [ -f .ddev/commands/host/gen-local-files ]
    [ -f .ddev/commands/host/tests ]
}

@test "gen-local-files is deprecated and calls devmode on" {
    set -eu -o pipefail
    run ddev add-on get "${DIR}"
    [ "$status" -eq 0 ]

    # We can't easily run 'ddev gen-local-files' without a full ddev environment
    # but we can check the content of the file
    grep -q "deprecated" .ddev/commands/host/gen-local-files
    grep -q "ddev devmode on" .ddev/commands/host/gen-local-files
}

@test "override and cleanup phpcs files" {
    set -eu -o pipefail
    
    # Create conflicting files
    echo "existing" > phpcs.xml.dist
    echo "extra" > phpcs.xml
    echo "extra2" > phpcs.standard.xml
    
    # Run the installation
    run ddev add-on get "${DIR}"
    [ "$status" -eq 0 ]
    
    # Verify phpcs.xml.dist was overridden
    grep -q "#ddev-generated" phpcs.xml.dist
    
    # Verify other phpcs.*xml files were deleted
    [ ! -f phpcs.xml ]
    [ ! -f phpcs.standard.xml ]
}
