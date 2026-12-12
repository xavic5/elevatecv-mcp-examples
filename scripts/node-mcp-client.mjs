#!/usr/bin/env node
/**
 * Zero-dependency Node.js 22+ client for the ElevateCV AI Remote MCP Server.
 *
 * Usage:
 *   export ELEVATECV_API_KEY="ecv_live_YOUR_API_KEY"
 *   node scripts/node-mcp-client.mjs
 */

const MCP_URL = process.env.ELEVATECV_MCP_URL || "https://elevatecv-ai.com/api/mcp";
const API_KEY = process.env.ELEVATECV_API_KEY || "";

async function rpcCall(id, method, params = {}, requireAuth = false) {
  const headers = { "Content-Type": "application/json" };
  if (requireAuth) {
    if (!API_KEY) {
      throw new Error("Missing ELEVATECV_API_KEY environment variable (prefix ecv_live_).");
    }
    headers.Authorization = `Bearer ${API_KEY}`;
  }

  const res = await fetch(MCP_URL, {
    method: "POST",
    headers,
    body: JSON.stringify({ jsonrpc: "2.0", id, method, params }),
  });

  const payload = await res.json();
  if (!res.ok || payload.error) {
    throw new Error(`MCP error (${res.status}): ${JSON.stringify(payload.error || payload)}`);
  }
  return payload.result;
}

async function main() {
  console.log("1) Initializing MCP session...");
  const init = await rpcCall(1, "initialize", {
    protocolVersion: "2025-03-26",
    capabilities: {},
    clientInfo: { name: "elevatecv-mcp-examples", version: "1.0.0" },
  });
  console.log("Server:", init.serverInfo);

  console.log("\n2) Listing available MCP tools...");
  const { tools } = await rpcCall(2, "tools/list");
  for (const tool of tools) {
    console.log(` - ${tool.name}: ${tool.description.slice(0, 95)}...`);
  }

  if (!API_KEY) {
    console.log("\nSet ELEVATECV_API_KEY to invoke authenticated tools like extract_job_requirements.");
    return;
  }

  console.log("\n3) Calling extract_job_requirements...");
  const extraction = await rpcCall(
    3,
    "tools/call",
    {
      name: "extract_job_requirements",
      arguments: {
        jobTitle: "Lead Product Manager",
        jobDescription:
          "Seeking a Lead PM with 6+ years in B2B SaaS, SQL analytics, enterprise roadmap ownership, and fluent English. German or Spanish is a plus.",
        language: "en",
      },
    },
    true
  );

  console.log(extraction.content?.[0]?.text || JSON.stringify(extraction, null, 2));
}

main().catch((err) => {
  console.error(err.message);
  process.exit(1);
});
