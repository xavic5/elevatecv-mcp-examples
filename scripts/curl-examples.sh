#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${ELEVATECV_BASE_URL:-https://elevatecv-ai.com}"
API_KEY="${ELEVATECV_API_KEY:-}"

echo "=== 1. MCP Discovery (Public GET — no key required) ==="
curl -sS "${BASE_URL}/.well-known/mcp.json" | head -n 35
echo ""

echo "=== 2. MCP JSON-RPC tools/list (Public handshake) ==="
curl -sS -X POST "${BASE_URL}/api/mcp" \
  -H "Content-Type: application/json" \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "tools/list",
    "params": {}
  }'
echo ""

if [ -z "${API_KEY}" ]; then
  echo ""
  echo "Tip: Export ELEVATECV_API_KEY=\"ecv_live_...\" to also run authenticated REST v1 examples."
  exit 0
fi

echo ""
echo "=== 3. REST API v1 — Extract Job Requirements ==="
curl -sS -X POST "${BASE_URL}/api/v1/extract-requirements" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{
    "jobTitle": "Senior Backend Engineer",
    "jobDescription": "We are hiring a Senior Backend Engineer with 5+ years in TypeScript, Node.js, PostgreSQL, and AWS. Experience with Kubernetes and EU GDPR compliance is a strong plus.",
    "language": "en"
  }'
echo ""

echo ""
echo "=== 4. REST API v1 — Create or Update Vacancy (upsert_vacancy) ==="
curl -sS -X POST "${BASE_URL}/api/v1/vacancies" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Senior Backend Engineer",
    "description": "We are hiring a Senior Backend Engineer with 5+ years in TypeScript, Node.js, PostgreSQL, and AWS. Experience with Kubernetes and EU GDPR compliance is a strong plus.",
    "companyName": "Acme Europe",
    "department": "Engineering",
    "location": "Barcelona / Remote",
    "mustHaveSkills": ["TypeScript", "Node.js", "PostgreSQL", "AWS"],
    "niceToHaveSkills": ["Kubernetes", "GDPR"],
    "blindModeDefault": true,
    "retentionDays": 60
  }'
echo ""

echo ""
echo "=== 5. REST API v1 — Screen Candidate CV (Anti-Bias Blind Mode) ==="
curl -sS -X POST "${BASE_URL}/api/v1/screen" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{
    "job": {
      "title": "Senior Backend Engineer",
      "description": "5+ years in TypeScript, Node.js, PostgreSQL, and AWS.",
      "mustHaveSkills": ["TypeScript", "Node.js", "PostgreSQL", "AWS"],
      "niceToHaveSkills": ["Kubernetes", "GDPR"]
    },
    "cvText": "Backend Engineer with 6 years building high-throughput APIs in TypeScript and Node.js. Managed PostgreSQL clusters on AWS RDS and deployed microservices on Kubernetes.",
    "aliasCode": "CAND-01",
    "blindMode": true,
    "language": "en"
  }'
echo ""

echo ""
echo "=== 6. REST API v1 — List Saved Vacancies ==="
curl -sS -X GET "${BASE_URL}/api/v1/vacancies?includeCandidates=false&blindMode=true" \
  -H "Authorization: Bearer ${API_KEY}"
echo ""
