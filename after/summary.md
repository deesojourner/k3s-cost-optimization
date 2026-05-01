# Cluster Optimization Summary

## What Was Done
1. Installed Metrics Server (already bundled in k3s)
2. Captured baseline cluster state
3. Deployed web-app and redis with intentionally over-provisioned resources
4. Right-sized both deployments based on actual usage data
5. Applied LimitRange and ResourceQuota to the dev namespace
6. Removed Traefik (no ingress rules, no traffic, zero purpose)
7. Wrote reusable audit.sh and cleanup.sh scripts

---

## Before vs After

### Node Resource Usage

| Stage | CPU (cores) | CPU (%) | RAM (bytes) | RAM (%) |
|-------|-------------|---------|-------------|---------|
| Baseline (Chrome closed) | 1998m | 49% | 5038Mi | 31% |
| After optimization | 1262m | 31% | 4523Mi | 28% |
| **Reclaimed** | **736m** | **18%** | **515Mi** | **3%** |

### Pod Resource Reservations

| Pod | CPU Request (before) | CPU Request (after) | RAM Request (before) | RAM Request (after) |
|-----|----------------------|---------------------|----------------------|---------------------|
| web-app | 500m | 10m | 256Mi | 16Mi |
| redis | 500m | 10m | 256Mi | 16Mi |
| **Total** | **1000m** | **20m** | **512Mi** | **32Mi** |

**Reserved CPU reclaimed:** 980m
**Reserved RAM reclaimed:** 480Mi

---

## Actual Pod Usage (Final State)

| Pod | CPU Actual | RAM Actual |
|-----|------------|------------|
| web-app | 0m | 4Mi |
| redis | 2m | 5Mi |
| coredns | 2m | 13Mi |
| local-path-provisioner | 1m | 7Mi |
| metrics-server | 4m | 21Mi |
| **Total** | **9m** | **50Mi** |

---

## Key Findings

1. **The biggest cost was not Kubernetes.** Chrome alone was consuming ~1000m CPU
   and 2.6GB RAM on the same machine. On a homelab, your OS and
   non-cluster processes are your first optimization target.

2. **kubectl top pods lies by omission.** Pods showed ~8m CPU total while the
   node was burning 74%. The gap is k3s itself, the kernel, and host processes.
   Always watch node-level metrics, not just pod-level.

3. **Over-provisioning is silent and expensive.** We reserved 1000m CPU and
   512Mi RAM across two pods that were actually using 2m CPU and 9Mi RAM.
   That is 98% waste sitting as claimed resources the scheduler cannot touch.

4. **LimitRange is your safety net.** A pod deployed with zero resource config
   automatically received sane defaults — no manual intervention needed.

5. **Traefik cost nothing to remove.** Zero ingress rules, zero traffic,
   but it was running a LoadBalancer service and a daemonset. Removing it
   freed ~16Mi RAM and simplified the cluster considerably.

---

## Reusable Scripts

- `scripts/audit.sh` — run anytime to capture a full cluster snapshot
- `scripts/cleanup.sh` — removes completed pods and surfaces orphaned resources

