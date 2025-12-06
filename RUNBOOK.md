# Runbook - ShopSmart

## Deploy (developer)
1. Update charts/shopsmart/values.yaml with image repository and tag.
2. Run: ./scripts/deploy.sh dev

## Rollback
- Use `helm rollback` to revert to previous revision.

## Troubleshooting
- Check pod logs: kubectl -n <ns> logs -l app=backend
- Check events: kubectl get events --sort-by='.metadata.creationTimestamp'

