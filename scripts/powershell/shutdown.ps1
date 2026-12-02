$ProjectRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
podman compose -f $ProjectRoot/envoy/compose.yml down
podman compose -f $ProjectRoot/backends/compose.yml down
podman network rm ecp-cluster-network --ignore