#!/usr/bin/env bats

# shellcheck source=/dev/null
. tests/base.bats

@test "Export with inline configuration (DRAWIO_CONFIG)" {
  docker_test "-e DRAWIO_CONFIG={\"defaultFonts\":[\"Helvetica\"]}" 0 "config-inline" "tests/data" -x file1.drawio
}

@test "Export with configuration file (DRAWIO_CONFIG_FILE)" {
  docker_test "-e DRAWIO_CONFIG_FILE=/data/config.json" 0 "config-file" "tests/data" -x file1.drawio
}

@test "Export with invalid configuration is skipped (DRAWIO_CONFIG)" {
  docker_test "-e DRAWIO_CONFIG=not-json" 0 "config-invalid" "tests/data" -x file1.drawio
}
