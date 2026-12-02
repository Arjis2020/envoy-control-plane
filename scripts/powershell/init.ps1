$ProjectRoot = Split-Path -Path (Split-Path -Path $PSScriptRoot -Parent) -Parent
podman network create ecp-cluster-network --ignore
podman compose -f $ProjectRoot/backends/compose.yml up -d
podman compose -f $ProjectRoot/envoy/compose.yml up -d