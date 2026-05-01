# k3s Cost Optimization Lab

A hands-on project accompanying the article:
**"Cost-Optimizing a Homelab Kubernetes Cluster on a Tight Budget"**

## What This Repo Contains

k3s-cost-optimization/
├── baseline/
│   ├── metrics-snapshot.txt        # kubectl top output before optimization
│   ├── all-resources.txt           # full resource audit dump
│   └── pvc-list.txt                # storage state before
├── manifests/
│   ├── web-app.yaml                # over-provisioned deployment (before)
│   ├── redis.yaml                  # over-provisioned deployment (before)
│   ├── limitrange-dev.yaml         # LimitRange for dev namespace
│   ├── resourcequota-dev.yaml      # ResourceQuota for dev namespace
│   └── rightsized-deployments/
│       ├── web-app-rightsized.yaml # corrected web-app manifest
│       └── redis-rightsized.yaml   # corrected redis manifest
├── scripts/
│   ├── audit.sh                    # captures full cluster state snapshot
│   └── cleanup.sh                  # removes orphaned resources
├── after/
│   ├── metrics-snapshot.txt        # kubectl top output after optimization
│   └── summary.md                  # full before/after findings
└── README.md


## Prerequisites

- Ubuntu 22.04+ machine
- k3s installed (`curl -sfL https://get.k3s.io | sh -`)
- kubectl configured (`~/.kube/config`)


## Quick Start

Clone the repo and run the audit script against your own cluster:

```bash
git clone https://github.com/deesojourner/k3s-cost-optimization
cd k3s-cost-optimization
./scripts/audit.sh baseline
```


## Key Results

| What | Before | After | Saved |
|------|--------|-------|-------|
| Node CPU | 1998m (49%) | 1262m (31%) | 736m |
| Node RAM | 5038Mi (31%) | 4523Mi (28%) | 515Mi |
| Reserved CPU | 1000m | 20m | 980m |
| Reserved RAM | 512Mi | 32Mi | 480Mi |
| Running pods | 7 | 5 | 2 removed |

## Follow Along

Each folder maps to a section in the article. Read the article,
clone the repo, and run the commands against your own cluster.

## License
MIT
