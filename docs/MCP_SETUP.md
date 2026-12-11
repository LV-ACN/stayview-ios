# MCP setup
1. Cursor Settings > Customize > MCPs. Enable "atlassian" and "figma" from .cursor/mcp.json.
2. Complete OAuth for each. Use Jira Cloud.
3. Smoke test in Agent: attach @docs/workshop-config.json and ask for the issue in jiraIssueKey and the frame at figmaDesignUrl.
4. If it fails: Command Palette > Clear All MCP Tokens, then reconnect. Otherwise use the no-MCP files in docs/jira_figma_artifacts/.
