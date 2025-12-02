#!/bin/bash
set -euo pipefail

# Variables (replace NETWORK_ID and SUBNET_ID with actual IDs from your OpenStack)
STACK_NAME=tier-stack
TEMPLATE_FILE=3tier.yaml
IMAGE_ID=debian-13
FLAVOR=m1.small
NETWORK_ID=stheoulle-network
SUBNET_ID=stheoulle-subnet

# Create stack
openstack stack create -t "$TEMPLATE_FILE" \
  --parameter image_id="$IMAGE_ID" \
  --parameter flavor="$FLAVOR" \
  --parameter network_id="$NETWORK_ID" \
  --parameter subnet_id="$SUBNET_ID" \
  "$STACK_NAME"

# Poll stack status until it becomes CREATE_COMPLETE or CREATE_FAILED (or timeout).
echo "Waiting for stack '$STACK_NAME' to finish (polling)..."
MAX_SECONDS=900  # 15 minutes
SLEEP=5
elapsed=0
while true; do
  status=$(openstack stack show "$STACK_NAME" -c stack_status -f value) || status="UNKNOWN"
  echo "  status: $status"
  if [[ "$status" == "CREATE_COMPLETE" ]]; then
    echo "Stack create complete"
    break
  fi
  if [[ "$status" == "CREATE_FAILED" || "$status" == "ROLLBACK_IN_PROGRESS" || "$status" == "ROLLBACK_COMPLETE" || "$status" == "DELETE_IN_PROGRESS" ]]; then
    echo "Stack failed with status: $status"
    openstack stack show "$STACK_NAME" -c stack_status_reason -f value || true
    exit 1
  fi
  if (( elapsed >= MAX_SECONDS )); then
    echo "Timed out waiting for stack to finish (after ${MAX_SECONDS}s)"
    openstack stack show "$STACK_NAME" -c stack_status -c stack_status_reason || true
    exit 2
  fi
  sleep $SLEEP
  elapsed=$(( elapsed + SLEEP ))
done

# Show resources
openstack stack resource list $STACK_NAME

# Show outputs (print only the value)
echo "Web Load Balancer IP:"
openstack stack output show $STACK_NAME web_lb_vip -c output_value -f value
echo "Database IP:"
openstack stack output show $STACK_NAME db_ip -c output_value -f value
