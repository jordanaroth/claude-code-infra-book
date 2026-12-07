<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

Copy-and-Adapt:

Extract the following resources from main.tf into a reusable module at
modules/network/.

Resources to extract:
- aws_vpc.main
- aws_subnet.private (count = 3)
- aws_subnet.public (count = 3)
- aws_internet_gateway.main
- aws_route_table.public
- aws_route_table_association.public (count = 3)

Rules for the extraction:
1. Do NOT rename any resource label.
2. Do NOT modify any argument values — replace literals with variable references
   but preserve the exact same resulting values.
3. For every literal you replace with a variable, create a corresponding variable
   declaration in variables.tf with:
   - A descriptive name (not "value1")
   - An explicit type annotation (not just `type = string` for everything)
   - A description
   - A default only if the value is genuinely a safe default across all callers
   - A validation block if the variable has a constrained set of valid values
4. Create an outputs.tf that exposes: vpc_id, private_subnet_ids (list),
   public_subnet_ids (list), and any other attributes directly referenced
   by resources that are staying in the root module.
5. Generate a module block for the root module's main.tf that calls
   modules/network/ and passes all required variables.
6. Generate moved blocks for every resource address that changed as a result
   of the extraction.

Produce each file as a separate labeled code block.
