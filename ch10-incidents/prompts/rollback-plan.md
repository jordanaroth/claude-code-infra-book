<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

Generate a rollback plan for the following incident. 
Format as a checklist where each line must be initialed by a human before proceeding.

CURRENT BAD VERSION: payment-service:v3.1.9 (ECS task definition revision 47)
TARGET VERSION: payment-service:v3.1.8 (ECS task definition revision 46)
DEPLOYMENT METHOD: ECS rolling update via Terraform (aws_ecs_service)
DATABASE: RDS PostgreSQL 14, managed via Flyway migrations
RECENT MIGRATIONS: V47__add_payment_method_index.sql (additive, index only)
                   V46__add_idempotency_key_column.sql (additive, new nullable column)

Answer these questions explicitly before generating commands:
1. Is this rollback reversible? What would be lost or corrupted?
2. Are any recent migrations forward-only (destructive to previous app version)?
3. What in-flight state is at risk (queued jobs, open transactions, cached tokens)?

Then generate:
- Pre-rollback snapshot command
- The rollback command(s)
- Post-rollback verification commands
- Expected output of each verification command if rollback succeeded
