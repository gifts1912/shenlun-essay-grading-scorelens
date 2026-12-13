# Shenlun Essay Grading & Feedback · ScoreLens

Shenlun essay grading: extract scoring points from the given materials with sources, mark each hit, partial or missed, check word count and structure, comment in Word, and log lost points locally. Reference scoring for civil service exams.

## MCP configuration

```json
{
  "mcpServers": {
    "scorelens": {
      "command": "npx",
      "args": ["-y", "shenlun-essay-grading-scorelens-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
