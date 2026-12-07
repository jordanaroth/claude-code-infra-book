<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

Review the loaded Terraform for single points of failure in the prod environment.
Enumerate:
1. Any stateful resource (RDS, ElastiCache, EFS) with count=1 or single-AZ configuration
2. Any NAT Gateway topology where AZ failure eliminates outbound connectivity for a tier
3. Any hardcoded AZ references (availability_zone = "us-east-1a") on resources that
   should be AZ-agnostic
4. Any shared infrastructure (SGs, subnets, load balancers) referenced by multiple services
   where its failure has multi-service blast radius
5. Any resource missing deletion_protection, backup retention, or point-in-time recovery
   where those exist as Terraform arguments

For each finding, state exactly which other resources depend on it and what their
failure mode looks like.
