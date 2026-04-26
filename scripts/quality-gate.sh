#!/usr/bin/env bash
set -euo pipefail
cd app
mvn -B clean verify
cd ..
trivy fs --severity HIGH,CRITICAL --exit-code 0 .
