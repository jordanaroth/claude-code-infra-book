#!/usr/bin/env bash
# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

#!/usr/bin/env bash
# normalize-findings.sh
# Requires: jq, tfsec, checkov, trivy

TF_DIR="${1:-.}"
OUTPUT_FILE="${2:-/tmp/normalized-findings.json}"

# Run scanners
tfsec "$TF_DIR" --format json --out /tmp/tfsec.json 2>/dev/null || true
checkov -d "$TF_DIR" -o json --output-file /tmp/checkov.json 2>/dev/null || true
trivy config "$TF_DIR" --format json --output /tmp/trivy.json 2>/dev/null || true

# Normalize and merge
jq -s '
  # tfsec findings
  (.[0].results // [] | map({
    tool: "tfsec",
    rule_id: .rule.id,
    severity: .rule.severity,
    file: .location.filename,
    line: .location.start_line,
    resource: .rule.service,
    description: .rule.summary
  })) +

  # checkov findings
  (.[1].results.failed_checks // [] | map({
    tool: "checkov",
    rule_id: .check_id,
    severity: (.severity // "UNKNOWN"),
    file: .repo_file_path,
    line: .file_line_range[0],
    resource: .resource,
    description: .check.name
  })) +

  # trivy findings
  (.[2].Results // [] | map(.Misconfigurations // []) | flatten | map({
    tool: "trivy",
    rule_id: .ID,
    severity: .Severity,
    file: .CauseMetadata.Resource,
    line: (.CauseMetadata.StartLine // 0),
    resource: .CauseMetadata.Resource,
    description: .Title
  }))
| sort_by(.severity)
' /tmp/tfsec.json /tmp/checkov.json /tmp/trivy.json > "$OUTPUT_FILE"

echo "Normalized $(jq length "$OUTPUT_FILE") findings to $OUTPUT_FILE"
