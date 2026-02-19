# OpenTelemetry Host Observer

Docker-based OpenTelemetry Collector configuration for collecting host system metrics using the `hostmetrics` receiver.

## Overview

This setup runs the OpenTelemetry Collector in a Docker container with host access to collect system-level metrics (CPU, memory, disk, network, etc.) and export them via OTLP.

## Quick Start

```bash
chmod +x docker-launch.bash
./docker-launch.bash
```

## Configuration

| Component | Description |
|-----------|-------------|
| **Receiver** | `hostmetrics` - collects system metrics from the host |
| **Processors** | `batch` (optimization), `resourcedetection/system` (adds host info) |
| **Exporters** | `otlp_grpc` (localhost:4317), `otlp_http` (localhost:4318) |
| **Collection Interval** | 30 seconds |

## Requirements

- Docker with host network support
- Access to host filesystem (`/`)
- Backend accepting OTLP metrics at `localhost:4317`

## Key Mounts & Flags

| Flag/Volume | Purpose |
|-------------|---------|
| `-v /:/hostfs:ro` | Read-only access to host filesystem |
| `--pid=host` | Access to host process namespace |
| `--cgroupns=host` | Access to host cgroup metrics |
| `--network host` | Direct access to host network interfaces |
| `--privileged` | Required for system-level metrics access |

## Collected Metrics

- CPU (utilization, time)
- Memory (usage, utilization)
- Disk I/O
- Filesystem (usage, utilization)
- Network traffic
- Paging/Swap
- Process counts

> **Note:** The `process` scraper (per-process metrics) is commented out by default to reduce cardinality.

## Verify Collection

```bash
# Check container is running
docker ps | grep otelcol-observer

# View logs
docker logs otelcol-observer

# Stop collector
docker stop otelcol-observer
```