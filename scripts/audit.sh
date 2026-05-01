#!/bin/bash
# audit.sh — Capture a full cluster resource snapshot
# Usage: ./scripts/audit.sh [output-dir]

OUTPUT_DIR=${1:-baseline}
mkdir -p "$OUTPUT_DIR"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

echo "=== Cluster Audit: $TIMESTAMP ===" | tee "$OUTPUT_DIR/metrics-snapshot.txt"
echo ""

echo "--- Node Resource Usage ---" | tee -a "$OUTPUT_DIR/metrics-snapshot.txt"
kubectl top nodes | tee -a "$OUTPUT_DIR/metrics-snapshot.txt"
echo ""

echo "--- Pod Resource Usage (all namespaces) ---" | tee -a "$OUTPUT_DIR/metrics-snapshot.txt"
kubectl top pods -A | tee -a "$OUTPUT_DIR/metrics-snapshot.txt"
echo ""

echo "--- All Resources ---" 
kubectl get all -A > "$OUTPUT_DIR/all-resources.txt"
echo "Saved to $OUTPUT_DIR/all-resources.txt"

echo "--- Storage State ---"
kubectl get pv,pvc -A > "$OUTPUT_DIR/pvc-list.txt"
echo "Saved to $OUTPUT_DIR/pvc-list.txt"

echo ""
echo "✅ Audit complete. Files saved to $OUTPUT_DIR/"
