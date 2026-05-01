#!/bin/bash
# cleanup.sh — Remove orphaned resources from the cluster
# Usage: ./scripts/cleanup.sh

echo "=== Kubernetes Cluster Cleanup ==="
echo ""

echo "--- Deleting completed/failed pods ---"
kubectl delete pods -A --field-selector=status.phase=Succeeded
kubectl delete pods -A --field-selector=status.phase=Failed

echo ""
echo "--- Listing empty or orphaned ConfigMaps ---"
kubectl get configmaps -A | grep -v "kube-root-ca\|coredns\|cluster-dns\|local-path\|extension-apiserver\|kube-apiserver"

echo ""
echo "--- Current namespace summary ---"
kubectl get namespaces

echo ""
echo "--- Current resource usage ---"
kubectl top nodes
kubectl top pods -A

echo ""
echo "✅ Cleanup complete."
