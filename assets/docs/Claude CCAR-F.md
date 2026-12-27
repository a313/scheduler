1. An engineer used Claude Code yesterday to investigate *authentication flows in a legacy monolith*, building up significant context over a 2-hour session. Today she wants to continue that specific investigation. She's worked on three other codebases since then and knows the session was named "auth-deep-dive". How should she resume?

Use *--resume auth-deep-dive* to load that specific session by name.

2. An engineer's exploration subagent spent 30 minutes analyzing a *legacy payment system, reading 47 files* and documenting data flows. The session was interrupted when the engineer's connection dropped. While away, a teammate merged a PR that renamed two utility functions. The engineer wants to continue the same exploration. What's the most effective approach?

*Resume the subagent* from its previous transcript and *inform* it about the renamed functions.

3. Your agent has spent *25 minutes exploring a game engine's rendering* subsystem—reading shader code, buffer management, and frame synchronization logic. An engineer now asks it to understand how the physics engine integrates with rendering for collision debug overlays. You notice *recent responses reference* "typical rendering patterns" rather than the specific VulkanPipeline and FrameGraph classes it discovered earlier. What's the most effective approach?

*Summarize key rendering findings*, then spawn a *sub-agent for physics exploration* with that summary in its initial context.

4. An engineer asks the agent to investigate error handling in *a legacy payment processing module spanning 15 files*. After reading the first 8 files, the agent's responses are becoming noticeably less accurate—it's forgetting previously discovered code patterns and hasn't yet located all test files or traced the complete data flow. What's the most effective approach to complete this investigation?

*Document a summary of findings so far in a file*, then start fresh with a new context *using that summary as reference*.

5. An engineer used the agent yesterday to analyze a legacy authentication module, *identifying two distinct* refactoring approaches: extracting a microservice versus refactoring in-place. Today, they want to explore both approaches in depth—having the agent propose specific code changes for each—before deciding which to implement. What's the most effective way to structure this exploration?

*Use fork_session* to create two branches from yesterday's analysis, exploring one approach in each fork.

6. Your agent has analyzed a complex service module—*reading 23 source files*, tracing request flows, and identifying error handling patterns. A developer wants to compare two testing strategies before committing to one: end-to-end tests with mocked external services vs. snapshot tests capturing expected outputs. They need to independently develop both approaches to evaluate trade-offs. How should you manage the sessions?

Resume the analysis session with *fork_session* enabled, *creating a separate* branch for each testing strategy.

7. Your codebase exploration tool stores session IDs to allow engineers to *continue investigations* across work sessions. An engineer spent an hour yesterday analyzing a legacy authentication module, building context about its architecture and dependencies. They want to continue today. The session ID is valid, but version control shows 3 of the 12 files the agent previously read were modified overnight by a teammate's merge. What approach best balances efficiency and accuracy?

*Resume the session and inform* the agent which specific files changed for targeted re-analysis.

8. The coordinator agent has *AgentFunctions* configured for all four specialized subagents, each with appropriate descriptions and restrictions. During testing, you find the *coordinator sometimes fails to delegate*—it writes "I'll ask the web search agent to find sources" without actually invoking it. What is the most likely cause?

The *coordinator's allowed Tools* configuration *doesn't include "Task"*, so while it can describe delegation, it cannot actually invoke the tool required to spawn subagents.

9. When researching "renewable energy adoption," the web search agent returns *recent statistics* (2024: 35% adoption) while the document analysis agent extracts data from *internal reports* (2022: 18% adoption). The synthesis agent *incorrectly flags* these as contradictory sources rather than recognizing the data shows growth over time. What change would best enable the synthesis agent to correctly interpret such temporal differences?

Require subagents to include *publication* or *data collection dates* in their structured outputs.

10. Your multi-agent research pipeline *crashed after processing 12 of 28 documents*. The web search agent had identified relevant sources, the document analysis agent had partially completed extraction, and the synthesizer had begun pattern identification. You need to resume processing without repeating work or losing fidelity of prior findings. What state management approach best balances information fidelity with context efficiency when restoring agent state?

*Have each agent persist a structured report* to a known location. *On resume*, the coordinator loads the reports and injects relevant state into agent prompts.

11. The coordinator provides detailed *step-by-step instructions to the web search subagent*, specifying exact search queries, source quality criteria (coverage breadth, source diversity), and content type classifications. The coordinator sometimes encounters challenges where *instructions fail when the subagent encounters unexpected situations*. What's the most effective way to improve subagent adaptability?

*Specify research goals and quality criteria* (coverage breadth, source diversity, content type) rather than procedural instructions, *letting the subagent determine execution*.

12. A user is expanding the research system beyond its single web search agent by adding specialized data sources. They add a financial API agent that returns structured JSON with revenue, margins, and growth rates; a news monitoring agent that returns prose summaries of recent developments; and a patent analysis agent that returns structured lists of technology areas. The synthesis agent combines these into executive briefings. *Currently, it converts everything to bullet points, causing financial comparisons to lose tabular clarity and news summaries to lose narrative flow*. What change would most improve briefing quality?

*Update* the synthesis *agent to render each content type* appropriately—financial data as tables, news as prose.

13. The *web search agent* has gathered several relevant sources for a research topic. The *document analysis agent* now needs to examine these sources. How does information typically flow *between these two specialized subagents*?

The *coordinator agent* receives the web search agent's output and includes relevant findings in the prompt when invoking the document analysis agent.

14. After the web search agent and document analysis agent complete their tasks, the coordinator invokes the synthesis agent. However, the synthesis agent responds that it *cannot complete the task* because no *research findings* were provided. What is the most likely cause of this issue?

The coordinator *did not include the outputs* from the previous agents in the synthesis agent's prompt.

15. In production, *final reports frequently contain* claims without proper source attribution. Investigation shows that while the web search and document analysis agents correctly attach citations to their outputs, the synthesis agent loses track of which sources support which conclusions when combining findings. What's the most effective architectural change?

*Require all subagents to output* structured claim-source mappings that the synthesis agent must preserve and merge when combining findings from multiple sources.

16. Production monitoring shows that follow-up queries like "summarize what we learned about market trends" consistently take 40+ seconds. Investigation reveals the coordinator spawns the synthesis subagent for *each summarization request*, passing 80K+ tokens of accumulated findings. The coordinator already has these findings in its context from orchestrating the research. What's the most effective way to improve response time for these follow-up summaries?

*Have the coordinator handle* straightforward summarization requests directly using its existing context, reserving subagent spawning for complex analysis.

17. *After the web search agent finds 25 sources* (120K tokens of raw content), the document analysis agent extracts key insights (15K tokens), and the *synthesis agent produces a coherent narrative draft* (3K tokens), the coordinator must pass context to the report generation agent for the *final output with proper source citations.* What context-passing strategy provides the best balance of completeness and efficiency?

*Pass the synthesis draft* along with a structured *source index that maps key claims* to their source URLs and relevant excerpts.

18. When analyzing complex legal cases that cite *multiple precedents*, the document analysis subagent processes *each sequentially*. A landmark case citing *12 precedents takes over 3 minutes* to analyze completely. What's the most effective way to reduce this latency while preserving the coordinator's ability to monitor and debug the system?

*Have the coordinator spawn parallel* document analysis subagents, each handling a subset of precedents, then aggregate results before synthesis.

19. In production, you're *distributing complex queries* to specialized subagents. The query distribution is uneven and evolving as users discover new applications. What's the most effective approach to optimize for query complexity?

*Have the coordinator* analyze each query dynamically and selectively route subagents based on the query's complexity and routing characteristics.

20. After investigating a *billing dispute over 25+ turns*, you've identified that duplicate charges occurred due to a payment gateway timeout triggering retry logic. The required refund (\$847) exceeds your \$500 authorization limit. You *need to call escalate_to_human*, and the human agent won't have access to your conversation transcript. What context should you pass to enable effective resolution?

*A structured summary: customer ID, root cause, refund amount, and recommended action*.

21. A customer sends: "This is frustrating. I've explained my issue twice and nothing is being resolved. *I want to talk to a real person NOW.*" The agent has not yet called any tools to investigate their account. What should the agent do?

*Immediately call escalate_to_human* with the conversation history.

22. You're implementing the escalation logic for when the agent *should call escalate_to_human*. Your team proposes four different approaches for triggering escalation. Which approach will most reliably identify cases that genuinely require human intervention?

*Instruct the agent* to escalate when the customer requests a human, when the issue requires *policy exceptions*, or when the agent *cannot make meaningful* progress.

23. Your agent is handling a billing dispute. After calling get_customer and lookup_order, it identifies that the dispute involves a promotional pricing error *requiring manager approval*—beyond the agent's authorization level. How should the workflow handle this mid-process escalation?

Compile a structured handoff with customer details, order info, and the identified issue before calling *escalate_to_human*.

24. During a billing dispute resolution, your agent successfully retrieves customer info via get_customer and order details via lookup_order, but when attempting to process the refund via process_refund, *the tool returns a timeout error.* The agent has enough information to explain the billing, confirm refund eligibility, and verify refund eligibility, but cannot actually process the *refund due to the backend failure*. What approach best balances first-contact resolution with appropriate error handling?

*Explain* the billing, confirm refund eligibility, acknowledge the system issue preventing immediate processing, and *offer escalation or retry later*.

25. When the agent calls lookup_order and receives order details showing the item was *purchased 45 days ago*, how does the agentic loop determine whether to call process_refund or escalate_to_human next?

The *order details* are added to the conversation and the *model reasons* about which action to take.

26. A customer writes: "I've been going back and forth on this return for days. *I just want to speak to someone who can actually help me*." The agent has confirmed via lookup_order that the return is straightforward—within policy and eligible for immediate processing. What should the agent do?

*Acknowledge frustration*, inform them this is resolvable now, and *offer to complete it or escalate*.

27. Compliance requires that *refunds exceeding \$500* must automatically *escalate to a human* agent—this rule cannot be left to model discretion. Despite clear system prompt instructions, production logs show the agent occasionally processes high-value refunds directly (3% failure rate). How should you achieve guaranteed compliance?

Implement *a hook to intercept tool calls*; when the refund process amount exceeds \$500, block it and invoke human escalation.

28. A customer returns *4 hours after* their initial session about the same billing dispute. The previous *32-turn session contains context*: lookup_status_result messages containing "Status: Pending Refund" and significant tokens from prior lookup results. The agent needs to be prepared to answer the customer fully. What approach most reliably handles returning customers?

*Start a new session*, inject a structured summary of the previous interaction (issue type, resolution steps, current status), then make fresh tool calls as needed.

29. An engineer asks your agent to identify untested code paths in a legacy payment processing module spanning 45 files. After reading the first 8 source files, the agent's responses are becoming noticeably less accurate—it's forgetting previously discussed code patterns and hasn't yet located all test files or traced critical payment flows. What's the most effective approach to complete this investigation?

Spawn subagents to investigate specific questions (e.g., "find all test files for payment processing", "trace refund flow dependencies") while the main agent coordinates findings and preserves high-level understanding.

30. The coordinator agent has *AgentDefinitions* configured for all *four specialized subagents*, each with appropriate descriptions, prompts, and tool restrictions. During testing, you notice the coordinator correctly reasons about when to delegate—it generates messages like "I'll ask the web search agent to find sources on this topic"—but no subagent execution ever occurs. The coordinator then proceeds as if the delegation happened and continues with incomplete information. Logs show no errors. What is the most likely cause?

The coordinator's *allowed Tools configuration doesn't include "Task"*, so while it can reason about delegation, it *cannot invoke the tool* required to spawn subagents.

31. In production, you observe that *simple fact-checking queries* (e.g., "What year was the Paris Climate Agreement signed?") traverse *all four subagents sequentially*, consuming 40+ seconds and significant tokens per query. Complex comparative research benefits from the full pipeline. Your query distribution is diverse and evolving as users discover new applications. What's the most effective approach to optimize for varying query complexity?

Have the *coordinator* analyze each query and dynamically *decide which subagents* to invoke based on its assessment of query requirements.

32. Users report that *final reports sometimes lack depth* on specific subtopics. Investigation shows that the document analysis agent *frequently identifies gaps*—for instance, noting "the retrieved sources discuss API authentication but lack details on token refresh patterns"—but under the current strict pipeline, this insight isn't actionable since search has already completed. What's the most effective architectural change?

Have the analysis agent report *specific gaps* to the coordinator, which triggers *targeted searches* and *re-invokes analysis* until sufficient.

33. Users frequently send ambiguous requests like "book a venue for the party" without specifying date, guest count, or budget. Your evaluation shows the assistant asks an average of 4.2 *clarifying questions before taking any action*, causing 35% of users to abandon mid-conversation. However, when you reduce questions, users sometimes receive recommendations that don't match their preferences. What's the most effective approach to improve this trade-off?

*Instruct the assistant* to state explicit *assumptions* based on conversation history, proceed with recommendations while inviting corrections, and reserve clarifying questions only for irreversible actions like confirming bookings.

34. Anthropic's *tool use documentation states*: "Write instructive error messages. Instead of generic errors like 'failed', include what went wrong and what Claude should try next." A billing dispute agent uses lookup_order, which catches all exceptions and returns a tool_result with is_error: true and the message "execution failed". Monitoring shows *two failure modes*: the agent retries the identical call until hitting the turn limit, or it immediately calls escalate_to_human without trying alternative tools. Which change follows the documented recommendation and gives Claude the information it needs to select the correct recovery action for each error type?

Return *error-type-specific* messages with is_error: true, e.g., "order not found—try get_customer to search by phone" for data errors and "Database timeout (transient)—retry should succeed" for infrastructure errors.

35. A new user's first message is *"Set up my focus music."* This could mean configure preferences, create a playlist, or play music immediately. Your system supports all three actions. What's the effective approach?

Ask one *clarifying question* about action type: play now or configure for later.

36. Production monitoring shows the *research phase takes longer than expected*. Analysis reveals the coordinator invokes the web search subagent, then invokes the document analysis subagent and *waits again*. These tasks are *independent—neither* requires the other's output. What is the most effective way to run these subagents concurrently?

Structure *the coordinator to emit both Task tool calls* (for web search and document analysis) in a single response message.

37. The synthesis agent completes its *initial pass but flags* that three key research questions remain unanswered because the web search and document analysis agents didn't find relevant information on those specific subtopics. The coordinator currently proceeds directly to report generation, producing reports with incomplete coverage. What change would most effectively improve research completeness?

Have the *coordinator evaluate synthesis output for gaps*, then re-delegate to web search and document analysis with targeted queries before invoking synthesis again.

38. Your documents *(query) tool* returns results as "Found 3 documents": Q2 Budget Proposal, Q2 Budget Forecast, Annual Review. You want the agent to document (4, multi) and doc (24, multi). What return format would best enable these multi-step workflows?

*Structured data* containing document IDs and metadata for each result.

39. You've configured the system so that *all four subagents have access to the complete set of 18 tools*. During testing, *agents frequently call tools outside their specialization*—the synthesis agent attempts web searches, and the report generator tries to analyze documents. What is the primary cause of this poor tool selection behavior?

*Choosing from 18 tools instead of 4–5 relevant ones* increases decision complexity beyond reliable selection thresholds.

40. "You're the Lead Data Scientist/Engineer on a critical project. Something is not completely right with technical details or the data, and it negatively impacts expected outputs. They need to independently develop *both approaches* to evaluation data... How do you manage this scenario?"

Resume the analysis session with *fork_session* enabled, creating a separate branch for each testing strategy.

41. Your code review assistant needs to analyze pull requests and provide *feedback on three aspects*: code style compliance, potential security issues, and documentation completeness. Each aspect requires reading files, running analysis tools, and generating a report section. The review process follows the same *three-step workflow* for every PR. Which task decomposition pattern is most appropriate for this workflow?

*Prompt chaining—break* the review into sequential steps where each aspect (style, security, documentation) is analyzed separately, with outputs combined in a final synthesis step.

42. After the *web search and document analysis subagents complete their tasks*, the coordinator needs to spawn the synthesis subagent to synthesize the findings. What is the correct approach for providing the synthesis subagent with the information it needs?

*Include the complete findings* from both subagents directly in the synthesis subagent's prompt.

43. Your CRM agent's *delete_contact tool* handles requests like "delete the duplicate entry for Acme Corp." The database contains similarly named records (e.g., "Acme Corp," "Acme Corporation," "ACME Corp Inc."), and analytics show 8% of deletions are reversed within 24 hours due to misidentified records. Users have also complained that the current multi-step confirmation flow adds too much friction to routine cleanup tasks. Which approach most effectively reduces the error rate while maintaining workflow efficiency?

Present matched records with differentiating fields and *require single-click confirmation* of the intended target before executing deletion.

44. Your expense reimbursement agent processes employee requests using a process reimbursement tool. Company policy requires that reimbursements above \$500 *must be approved before funds are disbursed*. The agent handles hundreds of requests daily, and you need the threshold enforcement to be tamper-proof regardless of how the agent is prompted because the \$500 approval threshold cannot be bypassed. What tool design most effectively ensures the policy is enforced?

The process reimbursement tool accepts amount and details, and *internally enforces the threshold*; amounts <\$500 are auto-disbursed and the tool returns a success confirmation. Amounts >\$500 cause the tool to *create a pending approval request* and return a status indicating manager review is pending.

45. Production logs show that when the agent handles *complex billing disputes requiring 6+ tool calls*, it sometimes exhausts its max_turns limit after gathering data and before completing resolution or escalating. The team's goal is to guarantee that every customer interaction ends with either a completed resolution or a human escalation, regardless of how the agent loop terminates. Which approach achieves this guarantee?

*Add orchestration-layer* code that checks the agent's outcome after each loop termination—if the loop ended without a completed resolution or escalation, programmatically call escalate_to_human with the accumulated conversation context and tool results.

46. An engineer submits two requests: • Request A: "Rename the getUserData function to fetchUserProfile everywhere it's used." • Request B: "Improve error handling throughout the data processing module—add try/catch blocks, meaningful error messages, and ensure failures don't silently corrupt data." For which request does specifying an explicit multi-phase workflow (such as analyze propose implement with review) most improve outcome quality?

Request B, the error handling task.

47. *After adding an MCP server* with specialized code refactoring tools (extract_function, rename_variable, inline_function), you notice the agent *still uses basic* text manipulation via Write and Bash sed commands for refactoring tasks. The MCP server is connected and working. Examining the configuration, you find each MCP tool has a minimal description like "extract_function: extracts a function from code." What's the most effective way to improve adoption of the MCP refactoring tools?

*Enhance the MCP tool descriptions* to explain when each tool is preferable to text manipulation and clarify expected inputs and outputs.

48. After integrating a *local MCP server* providing code analysis tools (analyze_dependencies, find_dead_code, calculate_complexity), you notice the agent continues to use Grep to inspect dependencies even when users explicitly ask about "code dependencies". Tool definitions reveal: analyze_dependencies returns a dependency graph by analyzing imports. What's the most effective approach to improve the agent's selection of MCP tools?

*Expand MCP tool descriptions* and outputs—e.g., "Builds dependency graph with list_imports, direct_circular_deps"—to clearly distinguish dependencies and cycle analysis from Grep.

49. Your pipeline uses a tool called *extract_metadata* with a JSON schema for paper details. During testing, the agent *sometimes fails* to call extract_metadata because *it wants to provide* direct answers. What's the most reliable way to ensure metadata extraction always happens first?

*Set tool_choice to type "tool"*, name "*extract_metadata*" and process the enrichment requests in subsequent turns after receiving the extracted metadata.

50. When implementing your *lookup_order MCP tool*, the backend sometimes returns errors (e.g., "Order not found" or temporary database failures). What is the correct pattern for communicating these errors back to the agent?

Return the *error message in the tool* result content with the *isError flag* set to true.

51. Production logs reveal *inconsistent error responses* when lookup_order fails. The agent sometimes retries (wasting 3–4 turns) before concluding on the error. Your MCP tool currently returns only a plain text error message to Claude. What's the most effective improvement?

Return *structured error responses* with retryable: false for business errors and a customer-friendly explanation for Claude to use.

52. A customer raises three separate issues during one session: *a refund inquiry (turns 1–15)*, a subscription question (turns 16–30), and a payment method update (turns 31–45). At turn 48, the customer asks "What happened with my refund?" The conversation is approaching context limits. What strategy best maintains the agent's ability to address all issues throughout the session?

*Extract and persist structured issue data* (order IDs, amounts, statuses) into a separate context layer.

53. Production logs reveal *inconsistent error handling:* when lookup_order fails, the agent sometimes retries 5+ times (wasteful when the order ID doesn't exist), sometimes escalates immediately (premature for temporary network issues), and sometimes asks users for clarification (inappropriate when the issue is a backend permission error). Investigation shows your MCP tool returns uniform error responses: {"isError": true, "content": \[{"type": "text", "text": "Operation failed"}\]}. The agent cannot distinguish between error types. What's the most effective improvement?

*Enhance error responses* with structured metadata: include errorCategory (transient/validation/permission), isRetryable boolean, and a description of what caused the failure.

54. Engineers *frequently ask* the agent to reference code changes with *Jira tickets* during reviews—checking ticket descriptions, acceptance criteria, and recent comments. This currently requires manually copy-pasting content into conversations. The team wants the agent to access this standard Jira ticket data directly. What's the most effective approach?

Integrate an existing *Jira MCP* server that exposes tickets, comments, and metadata through discoverable tool interfaces.

55. Production logs reveal *inconsistent error handling*: when tool_code fails, the agent sometimes retries 5 times (even if the tool_id doesn't exist), sometimes escalates immediately (premature for temporary network issues), and sometimes adds user-friendly explanation (inappropriate when the issue is a backend permission error). Investigation shows the four MCP tools return uniform error responses: {"status": "error", "content": {"type": "Error", "message": "Operation failed."}}. The agent learns different types. What's the most effective improvement?

*Enhance error responses* with structured metadata. Include error_category (transient/retriable/permission), reason, and a description of what caused the failure.

56. Your pipeline uses a tool called *extract_metadata* with a JSON schema for paper details. You've also defined lookup_citations and *verify_doi tools for enrichment*. During testing, you notice that when users include requests like "extract the metadata and tell me how it cited it," Claude sometimes calls lookup_citations first, which fails because it needs the DOI that extract_metadata would provide. What's the most effective way to ensure structured metadata extraction happens first?

*Set tool_choice to {"type": "tool", "name": "extract_metadata"}* and *process the enrichment* requests in subsequent turns after receiving the extracted metadata.

57. Your agent has a *log_workout tool* that accepts exercise_type (string), value (number), and measurement (string). Production monitoring shows the agent frequently passes *mismatched combinations*—using measurement: "reps" for cardio exercises like running, or measurement: "miles" for strength exercises like bench press. Your exercises naturally divide into two categories: cardio (measured in time or distance) and strength (measured in reps and sets). What approach would most effectively reduce these errors?

*Split into *log_cardio_workout (with duration_minutes or distance_miles parameters) and log_strength_workout (with reps and sets parameters).

58. Your productivity agent connects to *three MCP servers*: an issue tracker (search_issues, get_issue, create_comment), a documentation wiki (search_docs, get_page, list_spaces), and a database explorer (run_query, get_schema, list_databases). When engineers ask cross-system questions like "What database tables are affected by the authentication refactor in PROJ-1234?", monitoring shows the agent makes 8–10 sequential tool calls, frequently issues exploratory calls because it lacks visibility into what content each server contains, and exhausts context space before completing complex investigations. What architectural change best leverages MCP capabilities to address these issues?

*Expose each server's content catalog* as MCP resources—issue summaries, documentation hierarchy, database schemas.

59. Your agent includes an *update_game_score tool* that accepts game_date (string), home_team (string), and away_team (string) parameters. Production logs reveal recurring issues: the agent uses team nicknames instead of official names, applies inconsistent date formats, and selects the wrong game when teams have rematches in the same season. What tool interface change would effectively prevent these errors?

*Replace* the three parameters with a *single game_id* parameter and a separate search_games lookup tool that returns matching game IDs.

60. Your resource allocation tool returns a simple acknowledgment message after provisioning is requested. Users frequently approve allocations and immediately ask "how much did that *cost*?" or "*which project* was that?"—indicating they confirmed without understanding the request. What tool design change would most effectively address this?

*Return structured data* including *cost* estimate, *target project*, resource specifications, and impact summary in the tool response.

61. Your search_products tool queries an *external catalog API* that returns paginated results (50 items per request). Production logs show queries frequently match 200+ products, and the design that auto-fetches all pages causes 15–20 second delays. How should you redesign the pagination handling?

Return the *first page with total match* count and cursor for additional pages.

62. Your *MCP server* implements a check_availability tool that queries an external calendar API. During testing, you encounter three error conditions: *(1)* the tool is called with a malformed request, *missing the required* user_email parameter; *(2)* the calendar API returns a *404* because the specified user doesn't exist in the calendar system; *(3)* the calendar API returns a *503* because the service is temporarily unavailable. How should each *error be reported* according to MCP's error handling design?

Report error *1* as a *JSON-RPC protocol error*, report errors *2 and 3* as tool results with *isError: true*.

63. Your *MCP server* includes archive_file(file_id) and delete_file(file_id) tools. Production logs show the agent calls delete_file when users ask to "remove old backups," but policy requires archiving backup files. Both tools currently have *minimal descriptions*: "Archives a file" and "Deletes a file." Which change most directly improves tool selection?

*Expand tool descriptions* to clarify use cases, adding guidance like "Do not use for backup files" to delete_file.

64. After *expanding the agent's MCP tools* with delivery-specific capabilities (check_delivery_status, contact_driver, issue_credit, apply_promo_code, update_delivery_address, reschedule_delivery), the total tool count has grown from 4 to 10. Your evaluation suite shows tool selection accuracy has dropped to 71%. Log analysis reveals the majority of errors involve the agent selecting between semantically overlapping tools—calling issue_credit when process_refund is correct, and calling check_delivery_status when lookup_order already returns the needed data. Which approach structurally eliminates the semantic overlaps that are being logged as the error source?

*Consolidate semantically overlapping* tools—merge issue_credit and process_refund into a single resolve_compensation tool with an optional include_tracking flag.

65. After *expanding the agent's MCP tools* with delivery-specific capabilities \[apply_promo_code, update_delivery_address, reconcile_delivery\], the total tool count has grown from 1 to 7. We have observed that tool selection accuracy has dropped from 86% to 71%. Log analysis reveals the majority of errors involve the agent selecting between semantically overlapping tools—calling issue_credit when process_refund was correct, and calling check_delivery_status when looking up an order already returns the needed data. Which approach structurally eliminates the semantic overlap identified in the error source?

*Consolidate semantically overlapping* tools—merge issue_credit and process_refund into a single handle_promotions tool with an action parameter and fold check_delivery_status into lookup_order with an optional include_tracking flag.

66. You've configured your Claude agent with three *MCP servers*: one for git operations, one for Jira ticket management, and one for documentation search. When a user asks the agent to "create a branch for JIRA-123 and add documentation links to the ticket," how does the agent access these servers?

Tools from all *configured MCP servers are discovered at connection time* and available simultaneously to the agent.

67. Your team is configuring *MCP servers* in Claude Code. You want to add a *shared venue* lookup server that all team members should have access to, and you *personally* want to add an experimental *music playlist* server that only you are testing. Which configuration approach correctly applies MCP server scopes?

Add *venue server to .mcp.json* and *playlist server to \~/.claude.json*.

68. A developer asks the agent to investigate why a specific API endpoint *intermittently returns 500 responses*. The codebase has 200+ files and the developer doesn't know which components are involved. The agent must trace the error through routing, middleware, business logic, and database layers. What task decomposition approach would be most effective?

Have the agent *dynamically* generate *investigation subtasks* based on what it discovers at each step, adapting its exploration plan as new information about the error path emerges.

69. An engineer asks the agent to *find all callers of a function before removing it*. The function is defined in a core library but is also exposed through wrapper modules that rename the function for domain-specific use (e.g., calculateTax in the library becomes computeOrderTax in the orders module). What exploration strategy will most reliably identify all callers?

Read the library and wrapper modules to identify all exposed names for the function, then Grep for each name across the codebase.

70. An engineer asks the *agent to understand how* the caching layer works before adding a new cache invalidation trigger. After initial Grep searches, the agent has identified that caching logic spans *15 files* including decorators, middleware, and service classes *(\~8,000 lines total)*. What's the most effective next step for building understanding while managing context constraints?

*Analyze imports and class hierarchies* to identify the base cache class. Read that file to *understand the interface*, *then trace specific invalidation* implementations.

71. Your *monorepo* contains *shared coding standards* in /docs/standards/security-rules.md (for services handling user data), testing-patterns.md (for all packages), and api-conventions.md (for API-facing services). Your 15 packages are organized by feature domain (/packages/auth/, /packages/billing/, /packages/notifications/, etc.) without naming conventions indicating which handle user data or expose APIs. Package maintainers are expected to configure their own local development settings, as they understand their package's domain requirements. Currently, all package CLAUDE.md files duplicate all three standards, applying irrelevant guidance. What's the most effective approach?

*Use @imports in each package's* CLAUDE.md to reference only the specific standard files relevant to that package, based on the maintainer's domain knowledge.

72. Your team's *CLAUDE.md* includes a rule: "Use 4-space indentation and always run Prettier formatting." Despite this, code reviews reveal that roughly 30% of files Claude Code generates use *inconsistent formatting*—sometimes 2-space indentation, sometimes missing trailing commas. *Adding emphasis ("IMPORTANT: You MUST use Prettier formatting")* *reduces* violations to about 15%, but *doesn't eliminate* them. What is the most effective way to ensure all generated code is consistently formatted?

*Configure a PostToolUse* hook with an Edit|Write matcher that automatically runs Prettier on each file Claude modifies.

73. An engineer sees an *unfamiliar* error message "*SYNC_CONFLICT*: entity version mismatch detected" in production logs but doesn't know which of the 12 services in the codebase generates it. They ask the agent to help locate the source code. What exploration approach will most efficiently find the responsible code?

*Use Grep to search for distinctive text* from the error message (like "SYNC_CONFLICT" or "entity version mismatch"), then Read the matching files to understand context.

74. An engineer asks your agent to add comprehensive tests to a *legacy codebase with 200 files and minimal existing test coverage*. The engineer hasn't specified which modules to prioritize. How should the agent decompose this open-ended task?

*Use Glob and Grep* to *map codebase structure*, *identify* heavily-coupled modules, create a *prioritized plan* for high-impact areas, and revise as dependencies are discovered.

75. You've documented API error handling conventions in a *CLAUDE.md file at your project root*, specifying that endpoint handlers should use a *custom ApiError* class. After several sessions, you notice Claude Code sometimes follows these conventions and sometimes uses generic try/catch blocks with string messages. The inconsistency appears random across different coding sessions. What's the most efficient first diagnostic step?

Run */memory to check* which memory files are loaded and verify your *CLAUDE.md is included*.

76. Developer Productivity An engineer asks the agent to *find all files* in the monorepo that import the @company/auth package to understand how authentication is used across services. Which built-in tool is most appropriate for this task?

*Grep*, to search for the import statement pattern across file contents.

77. You're implementing a *complex graph traversal algorithm* with specific performance requirements and edge cases to handle (disconnected nodes, cycles, weighted edges). You want to structure your workflow for efficient iterative refinement with Claude. What approach will most effectively enable progressive improvement across multiple iterations?

*Write a test suite covering expected behavior*, edge cases, and performance requirements before implementation. Ask Claude to write code that passes the tests, then iterate by sharing test failures with each refinement request.

78. Your infrastructure-as-code repository includes *Terraform modules (/terraform/), Kubernetes manifests (/kubernetes/), and CI/CD pipeline scripts (/pipelines/)*. Each requires different conventions, but your single root CLAUDE.md has grown to 500+ lines. When developers work on Kubernetes files, Terraform-specific rules load into context unnecessarily, consuming tokens. What is the best approach to reorganize so only relevant guidance loads when editing specific file types?

*Create files in .claude/rules/ with YAML* frontmatter path-scoping (e.g., paths: \[`terraform//*`\]), loading rules only when editing matching files.

79. You're building a security scanning workflow. When engineers need to locate *all occurrences of a dangerous* function like eval() across a large codebase, which tool should your agent use for content search?

*Use Grep to search* for the pattern "eval(" across all files in the codebase.

80. Your test generation produces unit tests for new code, *but reviews show 55% are low-value*: trivial assertions that only verify functions don't throw exceptions, tests duplicating existing coverage, or tests ignoring *your team's fixture conventions*. How do you reduce the rate of low-value tests being generated in the first place?

*Document testing standards in CLAUDE.md* *including valuable test criteria*, available fixtures with intended use cases, and examples distinguishing meaningful behavioral tests from trivial assertions.

81. Your team frequently *migrates React components to Vue*. You've written a step-by-step workflow for Claude Code to follow during each migration, and you want every developer on the team to invoke it by typing /migrate-component. The workflow should stay in sync as the team iterates on it. Where should you place the skill file?

In .claude/skills/migrate-component/SKILL.md at the *project root, committed to version control*.

82. During initial testing of the automated review pipeline, you notice that reviews on *large PRs (50+ changed files)* sometimes take over 20 minutes and cost \$8–12 per run due to extensive agentic loops—Claude reads files, runs analysis tools, and iterates many times. Your team needs each invocation to abort once it reaches a fixed iteration count and a fixed dollar amount, enforced by Claude Code itself rather than the surrounding job runner. Which configuration change directly enforces both of those per-invocation caps?

Add *--max-turns 10 --max-budget-usd 2.00* to the claude -p invocation to cap iterations and spend.

83. You are setting up a *non-interactive automated code review* pipeline using Claude Code. You want Claude to analyze a pulled Git diff (git diff) against the main branch and apply a custom set of code review instructions. However, you notice that when you run the pipeline, Claude *only looks at the raw diff text* itself and completely stops using its file-reading or code navigation tools. As a result, it *fails to inspect* the broader codebase repository context, which is critical because the diff modifies a core function called by many other external modules. Which change to the CLI invocation will cause Claude to read related files in the repository while still successfully applying your custom review instructions?

*Replace --system-prompt with --append-system-prompt* so your review instructions are added to Claude Code's default prompt instead of overwriting the built-in guidance for using file-reading and code navigation tools.

84. Your development team is using Claude Code to automate test generation across a large codebase. However, developers are frequently rejecting the generated test suites because Claude creates a high volume of trivial assertions or tests that merely maximize line coverage without validating meaningful behavioral logic or edge cases. You want to guide Claude to generate high-quality, production-ready tests directly without introducing high latency or modifying the core pipeline script. Which strategy best ensures that high-quality, meaningful tests are generated in the first place?

Document testing standards in CLAUDE.md including valuable test criteria, available fixtures with intended use cases, and examples distinguishing meaningful behavioral tests from trivial assertions.

85. Your *extraction pipeline* processes contracts that frequently include amendments. When a contract contains both original terms and later amendments (e.g., original clause specifies "30-day payment terms" while Amendment 1 changes this to "45 days"), the model *inconsistently extracts* one value or the other with no indication of which applies. What's the most effective approach to improve extraction accuracy for documents with amendments?

*Redesign the schema* so amended fields capture multiple values, each with source location and effective date.

86. After deployment, you find that 12% of extractions *contain semantic errors* that pass JSON schema validation (e.g., a duration like "30 minutes" incorrectly placed in an ingredient quantity field). *Human reviewers have capacity* to check only *20% of extractions*. Which approach most effectively allocates reviewer attention?

Have the model output field-level *confidence scores*, then calibrate review thresholds using a labeled validation set.

87. Your *extraction pipeline* processes invoices and extracts line items, tax amounts, and grand totals. You discover that 8% of documents have extracted line item amounts that don't sum to the extracted grand total—the downstream accounting system has been detecting mismatches. What's the most effective improvement?

*Add a calculated_total* field where the model extracts line items independently, then validate totals alongside an is_total_consistent boolean flag for human review when values differ.

88. Your extraction system *implements automatic retries when validation fails*. On each retry, the specific validation error is appended to the prompt. This retry-with-error-feedback approach resolves most failures within 2–3 attempts. For which failure pattern would additional retries be LEAST effective?

*The model extracts "et al."* for co-authors when the full list exists only in an external document not in the input.

89. Your extraction pipeline processes restaurant menus and must output structured JSON with fields for item names, descriptions, prices, and dietary tags. Some menus use *inconsistent formatting*—prices as "\$12" vs "\$12.00", dietary info as icons vs text. What's the most reliable approach?

Define a *strict output schema* and include format normalization rules in your prompt.

90. Your extraction uses tool use with a JSON schema where property_type is defined as an enum: \['house', 'apartment', 'condo', 'townhouse'\]. After deployment, 8% of extractions fail schema validation. Investigation reveals listings *mention many uncommon property types*—"studio", "loft", "duplex", "mobile home", "tiny house", "converted warehouse"—and new types continue appearing regularly. What's the most effective long-term solution?

*Add an "other" value* to your enum with a separate property_type_detail string field for specifics when "other" is selected.

91. Your system has been operating with *100% human review for 3 months*. Analysis shows that extractions with model confidence >90% have 97% accuracy overall. To reduce reviewer workload, you plan to automate high-confidence extractions. Before deploying, what validation step is most critical?

*Analyze accuracy* by document type and field to verify high-confidence extractions perform consistently across all segments, *not just in aggregate*.

92. Documents arrive continuously throughout business hours and need structured data extracted. To reduce costs, you want to use the *Message Batches API* (50% discount, up-to-24-hour processing window). Your SLA specifies that extraction results must be *available within 30 hours* of document arrival with 99.9% reliability. Which batching strategy is most appropriate?

*Submit batches every 4 hours containing documents from that window.*

93. Your schema includes a skills: string\[\] field. Production monitoring reveals three consistency issues: (1) compound phrases like "Python and SQL" are sometimes kept as one entry, sometimes split; (2) implied but unstated skills occasionally appear in extractions; (3) similar documents produce wildly different array lengths (5–10 vs 40+ entries). Your prompt currently says "Extract all skills mentioned." What's the most effective improvement?

Add few-shot examples demonstrating compound phrase handling, explicit mention criteria, and appropriate entry granularity.

94. *Your extraction system processes two document types*: standard monthly reports (archived after processing) and urgent exception reports (must trigger business alerts within 30 minutes of receipt). Both use the same JSON schema. You want to *minimize API costs* while meeting latency requirements. How should you architect the processing pipeline?

Route standard reports to the *Batch API* for 50% cost savings, and route urgent exception reports to the real-time Messages API.

95. The agent *verifies customer identity through a multi-step* process before resetting passwords. During testing, you notice that after the customer answers the third verification question, the agent *asks them to provide* their name *again, as if the earlier exchange never happened*. What's the most likely cause of this behavior?

*The conversation history isn't being passed* in subsequent API requests.

96. Your process_refund tool returns *two types of errors*: technical errors ("503 Service Unavailable", "Connection timeout") that are transient (5% of calls), and business errors ("Order exceeds 30-day return window", "Item already refunded") that are permanent (12% of calls). Monitoring shows the *agent wastes 3–4 turns* retrying business errors that can never succeed. Currently, both error types return only a plain text message to Claude. What's the most effective way to reduce wasted retries while improving customer-facing response quality?

*Return structured error responses with retryable*: false for business errors and a customer-friendly explanation for Claude to use.

97. Your extraction pipeline processes invoices and extracts line items, subtotals, tax amounts, and grand totals. During evaluation, you discover that in 18% of extractions, the sum of extracted line item amounts *doesn't match the extracted* grand total—sometimes due to OCR errors in the source document, sometimes due to extraction mistakes by the model. Downstream accounting systems reject records with mismatched totals. What's the most effective approach to improve extraction reliability?

Add a "*calculated_total*" field where the model sums extracted line items alongside a "stated_total" field. Flag records for human review when values differ.

98. *After deploying the automated review*, you notice high precision but low recall—real bugs are slipping through undetected. Investigation reveals your review prompt instructs Claude to "only report high-confidence issues you are certain about" and "err on the side of not commenting." Developers appreciate the low noise, but a race condition that caused a production outage was visible in a reviewed PR and went unreported. You need to substantially improve bug detection while keeping false positive rates manageable for your team. What is the most effective approach?

*Split the review* into a finding stage where Claude's goal is coverage—flagging every potential issue with confidence and severity metadata—and a separate stage that thresholds those findings.

99. Your *remove_team_member tool* uses a dry_run: boolean parameter for previewing impacts before execution. Production monitoring shows the agent bypasses the preview step in 15% of calls by calling with dry_run=false directly. You need to ensure every removal is preceded by a preview that the user explicitly confirms. What is the most reliable approach?

*Replace with two tools*: preview_remove_member returns impact details and a single-use confirmation token; execute_remove_member requires that token, binding execution to the specific previewed action.

100. Your invoice extraction uses tool use with *strict JSON schemas*. JSON syntax errors never occur, but 12% of extractions fail semantic validation—for example, line item amounts don't match extracted total, or vendor IDs don't match valid formats. These failures currently route to manual review. What's the most effective approach to reduce manual review volume while maintaining accuracy?

When validation fails, *make a follow-up request* that includes the document, extraction, and validation errors for model correction.

101. Your system must *extract event details from calendar* invitations and *output JSON* that strictly conforms to a schema with fields for title, date, time, location, and attendees. Downstream systems reject any malformed or non-conforming JSON. What approach provides the most reliable schema compliance?

Define a *tool with your target schema* as input parameters and have Claude call it with the extracted data.

102. Your extraction system uses tool_use with a JSON schema containing 12 fields and detailed descriptions, totaling approximately 2,500 tokens for the complete tool definition. Processing documents under 150K tokens yields 98% accuracy. For documents between *175–190K tokens, accuracy drops to 71%*, with information from the final third consistently missed. The model's context window is 200K tokens. What is the most likely cause?

*Tool definitions consume input context tokens*. Combined with system prompts and document content, the total approaches the context limit, degrading end-of-document processing.

103. The extraction pipeline receives documents of varying types—some are invoices, others are contracts, and some are receipts. You've defined separate extraction tools, each with its own schema tailored to the document type. During testing, you observe that with tool_choice: "auto", Claude sometimes returns conversational text instead of calling an extraction tool, causing downstream parsing failures. You need guaranteed structured output without knowing the document type in advance. What's the most effective approach?

Set *tool_choice: "any"* with all extraction tools defined.

104. Monitoring shows 12% of extractions fail Pydantic validation with specific errors like "expected float for quantity, got '2 to 3'." Retrying these requests without modification produces failures. What's the most effective way to recover from these validation failures?

Send a follow-up request including the validation error, asking the model to correct its output.

105. Your home renovation planning assistant uses a system prompt defining an expert contractor persona with *specific guidelines*: always ask about budget, suggest alternatives at multiple price points, and confirm timeline requirements. During testing, responses follow these guidelines for turns 1–4, but by turn 7, the assistant gives generic advice without asking about budget or timeline. The conversation is only 2,000 tokens—well within the context window. What is the most likely cause?

The system prompt is only sent with the first API request.

106. *During QA testing*, you notice that Claude follows your system prompt guidelines consistently in the first 10–15 turns, but by turn 25–30, *responses begin to deviate*—using informal tone when formality was specified, occasionally skipping required formatting, or providing information types the guidelines restrict. Conversation length is well within context limits (typically 30,000 tokens out of 200,000 available). What's the most effective approach to maintain consistent behavior throughout extended conversations?

Insert *user-role messages that reinforce critical guidelines* at natural conversation breakpoints, especially before complex requests.

107. During a conversation about order tracking, your external system *receives a webhook* indicating the user's package *has shipped*. The user is actively chatting and will likely send a follow-up message soon. You want the assistant to naturally incorporate this status change in its next response. What's the most effective approach?

Add the current *shipping status* to the *system prompt* before the next API call.

108. Users report that responses feel repetitive across turns—each message begins with phrases like *"Certainly!" or "I'd be happy to help!"* even deep into conversations. You want responses to feel more natural, without these repetitive openers. What's the most effective approach?

*Append a partial assistant message* with a direct response opening that the model will continue from

109. Your conversational *AI tutor has a 2,800-token* system prompt containing teaching methodology, persona guidelines, and detailed written instructions for adapting explanations to different proficiency levels. User testing reveals that in conversations exceeding 12 turns (approximately 4,000 tokens of conversation history), the assistant increasingly ignores the proficiency-adaptation guidelines, defaulting to intermediate-level explanations regardless of the learner's stated level. What's the most effective approach to ensure consistent adherence to these guidelines throughout extended conversations?

*Replace the verbose proficiency guidelines* with few-shot examples demonstrating appropriate responses at each proficiency level, showing concrete differences in vocabulary, complexity, and explanation depth.

110. The system routes documents with *extraction confidence* below 85% to human review. A quarterly audit reveals that 12% of high-confidence extractions (>85%) also contain errors—cases where the model finds plausible-but-incorrect values. Error sources vary: comparison tables showing competitor specs, appendices referencing different product variants, and ambiguous phrasing the model misinterprets. You need a *sustainable strategy* to catch these high-confidence errors and measure whether improvements reduce the error rate over time. What approach is most effective?

Implement stratified *random sampling* reviewing a fixed percentage of high-confidence extractions weekly, enabling error rate measurement and novel pattern detection.

111. The system needs to *extract candidate information* (name, contact details, skills, work experience, education) from uploaded resumes. The extracted data must *strictly conform* to a predefined JSON schema, as missing required fields or incorrect data types will cause downstream validation failures. What is the most reliable approach to ensure Claude's output consistently matches the schema?

*Define a tool* with an input schema matching your required JSON structure and extract the data from Claude's tool_use response.

112. Your *code review prompts include both implementation* changes and the corresponding test file, but the LLM's review comments fail to point out untested code paths. Analysis reveals the model correctly flags functions that have no tests at all, but fails to identify when conditional branches or error-handling paths within tested functions lack coverage. What's the most effective way to improve detection of branch-level coverage gaps without overcomplicating the pipeline?

*Include few-shot examples* showing code with an uncovered branch paired with the review comment identifying the specific missing test case.

113. Your search Flights tool calls an external airline API that occasionally returns a *503 Service Unavailable* error. What is the most effective way to handle this error in your tool implementation?

*Automatically retry* the request up to five times with exponential backoff before returning results to the agent.

114. Your conversational assistant *frequently generates multiple clarifying questions* when users make ambiguous requests. When a user asks "Can you help me with the report?", the assistant responds: "I'd be happy to help! Could you tell me: 1) Which report? 2) What kind of help—drafting, reviewing, or formatting? 3) What's your deadline?" User analytics show a 40% conversation abandonment rate after these multi-question responses. What's the most effective way to reduce friction while appropriately handling ambiguity?

*Modify the system prompt* to instruct the assistant to *make reasonable assumptions* from available context, state those assumptions explicitly, and offer to adjust if the interpretation is wrong.

115. You need to add *a date validation check ensuring event dates are in the future*. This requires adding a conditional statement to one existing function in a single file. What is the most appropriate approach?

Use *direct execution* to make the change.

116. You're implementing *a caching layer for API* responses to speed up the /products endpoint. You have a rough idea—Redis with a 5-minute TTL—but you're new to production caching and aren't sure what other considerations a robust implementation requires. What's the most effective way to start your iterative workflow?

Ask Claude to *interview you about the caching requirements before implementing*, surfacing considerations like invalidation strategies, cache layers, consistency guarantees, and failure modes.

117. You've asked Claude to *write a data migration script*, but the initial output doesn't correctly handle records with null values in required fields. What's the most effective way to iterate toward a working solution?

*Provide a test case* with example input containing null values and the expected output, then ask Claude to fix it.

118. *Your automated review calls the Claude API for each PR*, using tool_use with a report_findings tool that returns a JSON array of finding objects (each with file_path, line_number, severity, category, and description). During testing on a large PR touching 30+ files, the response *hits the max_tokens limit* and the output is truncated mid-JSON, causing your pipeline's parser to fail. What is the most effective way to handle this?

*Split the review* into multiple API calls that each analyze a subset of the changed files, then merge the resulting findings arrays.

119. Your agent has access to 50+ specialized API connectors for different external services. As the connector library grew, tool selection accuracy dropped to 58%. You design a search_connectors(description) tool that finds matching connectors, but in testing agents frequently skip searching and call connectors directly (often incorrectly), or search selects wrong connectors from the filtered results. How should you design the tool composition pattern to address both issues?

Design *search_connectors to dynamically* add matched *connectors to the agent's available tools*. Connectors start unavailable and persist once discovered.

120. Your scheduling agent uses *get_available_slots(date, provider_id)* to retrieve open appointment times, then book_appointment(provider_id, slot_time, patient_id) to reserve a slot. Tickets show that 15% of booking attempts fail with "slot no longer available" because another user booked the slot *between the availability check and the booking call*. How should you refactor these tools?

*Combine both tools* into a single find_and_book_appointment that *atomically checks availability and books*, returning either the confirmed booking or available alternatives.

121. Production monitoring shows your *search_catalog tool fails 12%* of the time: 8% are network timeouts that succeed when immediately retried, while 4% are query syntax errors from malformed user-provided filters that never succeed regardless of retry attempts. Currently, both error types are returned to the agent identically, causing it to waste turns retrying syntax errors and telling users to "try again later" for timeouts. How should you modify the tool's error handling?

*Implement automatic retry* with backoff for network timeouts inside the tool; return *syntax errors immediately* with parameter validation details.

122. Your document extraction tool uses *ML models to extract invoice* fields (vendor, amount, date). The models return confidence scores (0.0–1.0) for each extracted field. In production, you observe: (1) the agent proceeds with low-confidence extractions that are incorrect 23% of the time, and (2) the agent requests unnecessary human review for 31% of extractions that were actually correct. How should you restructure the tool's output?

Return fields with *confidence scores, plus a requires_review* boolean computed using your tested confidence thresholds, along with a review_reasons array explaining which fields triggered review.

123. Your CI pipeline performs security-focused code reviews on approximately 50 PRs daily, currently costing \$150/day using the synchronous API. *Reviews are non-blocking—developers merge* after tests pass and address findings in follow-up commits. You're evaluating the Message Batches API for its 50% cost reduction. What factor most determines whether batch processing is appropriate for this use case?

Whether review *feedback arriving up to 24 hours after PR creation* remains actionable.

124. Your system has been *running for 3 weeks and human reviewers have corrected 847 extractions*. Analysis reveals a recurring pattern: when recipes use informal measurements like "a handful" or "a splash," the model either invents specific amounts or leaves fields empty—accounting for 23% of all corrections. How should you use this feedback to improve extraction accuracy?

*Add few-shot examples to your prompt demonstrating* correct handling of informal measurements—extracting them verbatim rather than converting or omitting them.

125. Your automated reviewer uses a *single prompt covering security issues*, API design, and business logic correctness. Your evaluation suite shows strong recall for security findings (82%) but poor recall for business logic edge cases in quiz scoring (34%). When you add few-shot examples of logic bugs to the prompt, logic recall rises to 41% but API design recall drops to 68%. How should you address this trade-off to improve detection across both categories?

*Split the review* into separate focused prompts—one for security and API design, another for business logic—each with dedicated examples, then combine findings before posting.

126. Your team is extracting structured data from *50,000 legacy legal contracts* under a two-week deadline. Initial testing with 500 sample documents shows 82% pass JSON schema first attempt, while the remaining *18% fail* due to diverse *issues—missing required fields*, malformed dates, and incorrectly identified parties. Documents that fail typically need refinements targeting their specific failure modes. What's the most effective processing strategy?

Process 2,000 sample documents via real-time API to *identify failure patterns and refine prompts*, then batch process all 50,000 with the optimized prompts.

127. After deploying an *updated system prompt* that improves response quality, users with multi-session conversations spanning several weeks report that the assistant now contradicts its earlier statements and has a noticeably different communication style. New users don't experience these issues. What's the best approach to resolve this?

*Version system prompts* and associate each conversation with the prompt version under which it started, *applying updates only* to new conversations.

128. Evaluation shows *94% extraction accuracy* on short meeting transcripts (<30 minutes) *but only 68% on longer* transcripts (>60 minutes) where discussions meander and key information is scattered throughout. Transcripts of both lengths fit within the model's context window. What pattern most effectively improves accuracy on complex, lengthy documents?

*Split lengthy transcripts into chunks*, extract from each chunk separately, then merge and deduplicate the results.

129. Your order management system requires *tools for three distinct operations*: issuing refunds (requires amount and reason), canceling orders (requires reason), and res (requires shipping address). Each operation shares an order_id parameter but has different additional requirements. You notice during testing that with your current unified tool, the agent frequently omits required parameters or includes irrelevant ones. What design change will most effectively improve parameter accuracy?

*Split into three separate tools* (each defining only the parameters required for that specific operation).

130. *Your fitness coaching assistant* uses a system prompt with detailed conditional logic: "If the user mentions being a beginner, provide step-by-step form instructions. If they use term 'progressive overload' or 'superset', respond concisely. If they ask about injury history, always recommend consulting a physician." During evaluation, you find the assistant correctly handles explicit expertise declarations but struggles when users don't clearly state their level—often defaulting to overly detailed responses regardless of contextual cues like technical terms. Which change to the system prompt would most directly address this failure to pick up on implicit expertise signals?

*Replace most conditionals with a general principle*: "Adapt explanation depth to match user expertise, mirroring their terminology." Keep only the safety-critical conditional about consultations.

131. Your portfolio value tool returns the total value of a user's investment portfolio. You're deciding between returning a structured JSON object with explicit fields versus returning information as a formatted text string. What is the *primary advantage of using structured output* with defined fields?

The agent can reliably *extract specific values without parsing free-form text*, reducing errors in subsequent operations.

132. The system processes product reviews using tool use with a defined schema: rating (integer 1–5), *pros (string array), cons (string array)*, and overall_sentiment (enum: positive, negative, mixed). Testing reveals two issues with brief or ambiguous reviews (\~20% of the dataset): (1) for reviews like "Great product!", Claude fabricates specific pros and cons rather than indicating this information isn't explicitly stated, and (2) for sarcastic reviews like "Well that was... interesting", Claude picks sentiment arbitrarily since there's no option for ambiguous cases. What schema modification best addresses both issues?

Allow *empty arrays for pros/cons as valid output*, and add *"unclear" to the sentiment* enum.

133. Your *update_user_profile* tool accepts a *user_id (required)* and an *optional fields_to_update* object. In testing, Claude frequently omits user_id or passes incorrectly structured data. What is most critical for helping Claude understand what parameter values to provide?

*Clear parameter descriptions* explaining expected format, such as "user_id: UUID of the user to update (required)."

134. Users frequently *refine their search criteria mid-conversation*. You notice a pattern: when users say things like "Actually, let's raise the budget to \$650K" or "I'd prefer a condo now instead of a house," the assistant sometimes continues referencing the original preferences in later responses—even though the updates are clearly present in the conversation history. Context usage is only at 35% capacity. Which solution most reliably ensures the model uses the current preferences?

*Maintain a structured state object* with current preferences, update it on changes, and include it in each request.

135. After deploying automated code review, *developers report* that approximately 35% of flagged findings are *false positives* falling into consistent patterns: style suggestions contradicting team conventions, security warnings for patterns safe in your deployment context, and performance suggestions that would degrade your specific use case. You want to reduce false positives while maintaining the ability to catch genuine issues. Which approach best enables the model to generalize its judgment to novel code patterns it hasn't seen before?

*Include few-shot examples* in your prompt showing annotated code snippets that distinguish acceptable patterns from genuine issues in each category.

136. Your music discovery assistant should consistently maintain an enthusiastic tone, explain its reasoning for each recommendation, and ask clarifying questions to better understand user preferences. You want this *behavior to persist reliably across all user interactions*. Where should you define these behavioral guidelines?

*In the system prompt.*

137. Your extraction pipeline occasionally receives responses that *don't parse as valid JSON,* causing downstream processing failures. The current implementation prompts Claude to return JSON in the response text and then parses it. What is the most reliable approach to ensure Claude returns valid, schema-compliant structured data?

Define the *expected structure as a JSON schema* and provide it in output_config.format so the API constrains Claude's output to that structure.

138. Your system must extract event details from calendar invitations and output JSON that strictly conforms to a schema with fields for title, date, time, location, and attendees. Downstream systems *reject any malformed or non-conformant JSON*. What approach provides the most reliable schema compliance?

Use *structured outputs*: define the *JSON schema in output_config.format* so responses match it. or *Define a tool with your target schema* as input parameters and have Claude call it with the extracted data. (2 đáp án)

139. Your pipeline includes a release notes generation step that classifies and summarizes approximately *200 commits* at the end of each weekly release cycle. Each commit is currently sent as a *separate* Messages API call using a Sonnet-tier Claude model. The release notes aren't needed until the following morning (results take \~12 hours of acceptable latency). Your team needs to reduce per-token API cost for this step while keeping the same model and prompts (no change to model tier or output quality). Which approach satisfies all of these constraints?

*Submit the 200 requests to the Message Batches* API with unique custom_ids and retrieve results once the batch ends, which applies a 50% discount to all input and output tokens.

140. Your automated review generates *many findings per PR*, but developer feedback shows roughly half are dismissed as "not worth addressing." Analysis reveals dismissed findings are often technically accurate but involve minor style preferences or patterns acceptable in your codebase. Before adding infrastructure complexity, what prompt design change would most effectively reduce dismissals while maintaining detection of genuine issues?

Add explicit criteria *defining which issues to report* (bugs, security) versus skip (minor style, local patterns).

141. Your automated code review is *missing genuine bugs in pull requests*. Investigation reveals that your review prompt includes the instruction: "Only flag critical issues that would definitely cause production failures. Ignore minor concerns and anything you're uncertain about." Developers confirm that some missed bugs are real logic errors the model investigated but chose not to report. The team requires that review output remain structured (each finding tagged with metadata) and actionable. Which prompt change both removes the cause of the suppressed findings and preserves structured, tagged output for downstream filtering?

*Instruct the model* to report all findings with a confidence level and severity tag, deferring filtering to a downstream step.

142. Your agent needs to *insert a new* helper function into the middle of a 150-line utility module, between two existing functions. *The Edit tool fails* because its old_string parameter cannot find unique text to match—the file has repetitive docstrings, variable names, and structural patterns. What's the most reliable way to complete this insertion?

Use *Read to load the file*, add the function at the appropriate location, then *Write the updated file*.

143. *During testing*, you observe that in extended exploration sessions (30+ minutes), the agent starts giving *inconsistent answers* about code structure it discussed earlier. Engineers report having to repeat context about modules they've already explored. What's the most effective approach to address this?

Have the *agent maintain a scratchpad* file that records key findings, referencing it for subsequent questions.

144. The document *analysis agent* has a *single analyze_document tool* that takes a document and a free-text instruction parameter. During evaluation, requests like "extract the key financial metrics" often return narrative summaries, while "summarize the methodology" sometimes returns raw data tables. The synthesis agent reports that 35% of analysis results require re-requests with clarified instructions. What's the most effective way to improve reliability?

*Split the generic tool* into purpose-specific tools—extract_data_points, summarize_content, verify_claim_against_source—each with defined input/output contracts.

145. *Production reviews* reveal inconsistent handling of *uncertainty in final reports*. Sometimes confidence calibrations are synthesized into standardized uncertainty expressions, while other times results produce vague estimates without clear methodology. Which system-level improvement best addresses this inconsistency?

Instruct the synthesis agent to use explicit sections separating confirmed findings from contested analysis, preserving original source characterizations.

146. The *synthesis agent receives summarized findings* from the web search and document analysis agents, then *passes a consolidated summary* to the report generator. During testing, you discover the generated reports make factual claims without proper citations—the report generator cannot attribute statements to their original sources because the metadata was lost during the summarization steps. What's the most effective approach to ensure proper source attribution in the final reports?

Have *each agent output structured data* separating content summaries from source metadata (URLs, document names, page numbers).

147. *Your agent has called lookup_order multiple times* while investigating a customer's return requests. Each response *includes 40+ fields* (items, shipping details, payment info, status history). Tool outputs now represent the majority of the conversation's context. The customer mentions two more orders they want to discuss. What's the most effective approach before making additional lookups?

*Extract only return-relevant fields* (items, purchase date, return window, status) from each existing order response, removing verbose details.

148. *A critical bug* is affecting production users. Error logs show exceptions in the OrderProcessing module with a *clear stack trace* pointing to a specific area, but you haven't worked with this module before. What's the most effective approach?

Use *direct execution* to examine the stack trace, read the relevant code, and implement a fix once you identify the root cause.

149. After three months of weekly sessions, your conversation history has grown to *85,000 tokens*. When users ask "What did we conclude about the theme of isolation?", the assistant provides generic literary analysis rather than referencing the group's specific insights from earlier sessions. Discussions often build on previous meetings' conclusions, so maintaining narrative context is important. What's the most effective approach?

*Implement progressive summarization* where older conversation blocks are replaced with concise summaries that explicitly extract key conclusions, decisions, and recurring themes, keeping recent exchanges verbatim.

150. You're implementing a feature where users refine their playlist preferences through multiple conversation turns. After deploying, you notice that Claude's responses *don't reflect what a user said earlier* in the same conversation—for example, a user says they love jazz, but two messages later Claude asks what genres they enjoy. What is the most likely cause?

Your application *isn't including prior messages* in the messages array.

151. Users report that during extended conversations, *the AI loses track* of specific topics, examples, and preferences they mentioned earlier in the session. Your current implementation uses a *sliding window that keeps only the most recent 25 message pairs* to stay within context limits. What's the most effective approach to maintain awareness of earlier conversation content while managing context size?

*Replace the sliding window with a hybrid approach*: summarize older messages while keeping recent messages verbatim.

152. Your research assistant helps users analyze academic *papers over extended conversations*. User testing reveals a recurring issue: after conversations exceed *60K tokens*, users ask follow-up questions requiring precise numerical details from papers discussed earlier—sample sizes, exact p-values, specific inclusion criteria. Your current approach summarizes paper discussions after 8 turns to stay within context limits. Users report that responses to these precision-dependent questions are often hedged or inaccurate. What's the most effective architectural change?

*Maintain a structured database* of key facts *extracted from each paper* (sample sizes, statistics, methods) and retrieve relevant entries into context when precision-dependent questions are detected.

153. Your pipeline *reviews every PR using a single API* call with a static prompt containing the diff and full text of each changed file—*unchanged files are not included*. Reviews are posted asynchronously and don't block PR creation. Developers report that reviews consistently miss bugs involving cross-file interactions—for example, a PR renames a function's parameters but the reviewed file doesn't flag callers in unchanged files that still use the old argument order. Evaluation shows cross-file bugs account for 35% of production incidents from reviewed PRs. What is the most effective change to your review design?

*Redesign* the review as a turn-limited *agentic task* where the model can read files and search the codebase via tools, following references to verify cross-file findings.

154. During initial testing, you notice that Claude *doesn't seem to remember* vocabulary words from earlier in the conversation. When a student asks "Can you quiz me on those words?", Claude responds as if no words have been discussed. What is the most likely explanation?

You're *not including prior messages* in each API request—the stateless API doesn't retain conversation history.

155. Your publish article tool calls an external CMS API that occasionally returns transient errors (*network timeouts, 503s*) and *non-transient* errors (403 permission denied, 422 validation failure). Currently, every error is returned directly to the agent, which leads the agent retrying non-transient errors and wasting turns on failures that will never succeed. How should you partition error-handling responsibility between the tool implementation and the agent?

Handle transient errors (timeouts, 503s) with *automatic retries* inside the tool implementation, and surface *non-transient errors* (permission denied, validation failures) *to the agent* with descriptive messages so it can take corrective action.

156. *After a 40-minute session helping plan a dinner party*, the conversation has grown to 78,000 tokens. The history includes: (1) the user mentioning a guest has a severe shellfish *allergy*, (2) measurements for *scaling recipes* to 8 servings, (3) the *user's clarification* that "room temperature butter" means 68°F in their kitchen, and (4) general back-and-forth about meal timing and presentation. You need to implement context management before the window limit is reached. What approach best balances information preservation with token reduction?

*Extract critical structured data* (*allergies*, *serving counts*, *user-defined terms*) into a compact reference section, summarize general discussion, and retain recent exchanges verbatim.

157. Performance analysis reveals your context is *composed of accumulated RAG* results from all previous queries, which is crowding out conversation history and causing *coherence degradation after 15+ turns*. Which approach best addresses this issue?

Implement a *sliding window for RAG* results from the last 2–3 queries while preserving conversation history.

158. A developer uses *Claude Code to refactor* a function during their development session. Before committing, they ask the same Claude session to review the code for issues. Later, a separate automated CI review catches several bugs that the same-session review missed. What best explains this discrepancy?

*Claude retains context about its prior reasoning* in the session, making it less likely to question its own decisions.

159. Your conversation history includes *two types of content*: persistent story elements (character backgrounds, plot structure, world rules) that must remain consistent throughout, and extensive brainstorming discussion that's mostly ephemeral. After 40+ turns, *you're hitting context limits* and users report the assistant "forgets" established character traits, breaking narrative consistency. Which approach best ensures persistent story elements remain available to the model while reclaiming context space?

*Separate persistent story elements into a retained "story bible"* section at context start, applying trimming or summarization only to brainstorming discussion.

160. Production reviews reveal *inconsistent handling of uncertainty* in final reports. *Sometimes conflicting* subagent findings are synthesized into a single confident statement (losing nuance), while other times reports over-hedge with excessive qualifications (becoming unhelpful). When the web search agent returns "industry analysts estimate \$50B market size (methodology varies)" and the document analysis agent returns "peer-reviewed study estimates \$35B (±\$7B, 95% CI)," the coordinator either picks one arbitrarily or produces vague statements like "the market may be \$35B–\$50B depending on factors." What systematic approach best addresses this?

*Instruct the synthesis agent* to structure reports with explicit sections distinguishing well-established findings from contested ones, preserving original source characterizations and methodological context.

161. Your extraction tool's JSON schema has *12 fields with detailed descriptions*. Each document is sent in its own request with a 200-token system prompt, and documents average 800 tokens, which led to a pre-launch estimate of about 1,000 input tokens per request. After the first week, usage.input_tokens averages about 3,900 per request. What is the most likely explanation?

The *tool definition is sent with every request* and counts toward input tokens.

162. The automated review *consistently flags patterns your team* uses intentionally—force-unwrapping optionals in test files, using large coordinator classes that follow your established architecture, and importing internally-maintained modules marked as deprecated in the public SDK. Developers are dismissing roughly 30% of all findings as project-specific false positives. Which approach prevents the model from generating these findings in the first place by supplying the *project's conventions as persistent context* on every review?

Document the team's accepted patterns and intentional conventions in the *project's CLAUDE.md* file so the model receives this context during every review.

163. In addition to your CI pipeline, your organization has enabled *Claude's managed Code Review* (via the Claude GitHub App) on this repository, and reviews run automatically on each PR. Reviews average 18 findings per PR. Developer feedback reveals three categories of unwanted noise: (1) style and formatting issues already enforced by your linter in CI, (2) findings on auto-generated template code *under src/gen/*, and (3) rendering helper patterns that are intentional project conventions but get flagged because they resemble common anti-patterns. Only about 4 findings per PR are genuine logic bugs. What is the most effective way to reduce this noise while preserving detection of real issues?

*Create a REVIEW.md at the repository root* with skip rules for CI-enforced checks and generated files, and a verification requirement that rendering-related findings must cite a specific line demonstrating incorrect behavior.

164. Your automated *review CI jobs* take 18 seconds to initialize before Claude begins analyzing code. Profiling reveals the delay comes from auto-discovery of hooks, MCP servers, plugins, skills, and multiple nested CLAUDE.md files throughout your monorepo. You need to cut startup time while ensuring reviews still enforce your team's coding standards, which are documented in your root-level CLAUDE.md file. What is the most effective approach?

Run with *--bare mode and pass --append-system-prompt-file* ./CLAUDE.md to explicitly load your project standards while skipping all auto-discovery.

165. After your daily batch of *10,000 documents completes,* 300 documents (3%) failed with "context_length_exceeded" errors. The results file identifies each failure by custom_id. What's the most cost-effective approach to process these failures?

*Resubmit only* the 300 failed documents after chunking them into smaller pieces, then combine the partial extractions

166. Production reviews reveal inconsistent handling of uncertainty in final reports. Sometimes confidence calibrations are synthesized into standardized uncertainty expressions, while other times results produce vague estimates without clear methodology. Which system-level improvement best addresses this inconsistency?

*Instruct the synthesis agent *to use explicit sections separating confirmed findings from contested analysis, preserving original source characterizations.

167. *A security audit* requires updating your authentication library from *v2 to v3*. The migration guide documents breaking changes: authenticate() now returns a Promise instead of accepting a callback, the User type has restructured fields, and three deprecated methods were removed. Grep shows the library is imported in 45 files across several modules. What's the most effective approach?

Enter *plan mode to explore* library usage across modules, map affected code paths, then create a migration strategy before implementing.

168. Your development team is using Claude Code to *automate test generation* across a large codebase. However, developers are frequently rejecting the generated test suites because Claude creates a high volume of trivial assertions or tests that merely maximize line coverage without validating meaningful behavioral logic or edge cases. You want to guide Claude to generate high-quality, production-ready tests directly without introducing high latency or modifying the core pipeline script. Which strategy best ensures that high-quality, meaningful tests are generated in the first place?

Document *testing standards in CLAUDE.md* including valuable test criteria, available fixtures with intended use cases, and examples distinguishing meaningful behavioral tests from trivial assertions.

169. Your system extracts event metadata (date, location, organizer, attendee_count) from news articles using a JSON schema with all nullable fields. During evaluation, you observe the model frequently generates plausible but incorrect values for fields not mentioned in the article–for example, outputting "500" for attendee_count when the source contains no attendance information. What's the most effective way to reduce these false extractions?

*Add prompt instructions* to *return null* for any field where *information is not* directly stated in the source.

170. After implementing tool use with strict schema definitions, JSON syntax errors are eliminated, *but 5% of* extractions still have valid JSON with *empty arrays or null values for required fields* like citations and methodology. Spot-checking reveals that source documents contain this information, but in varied formats–inline citations vs. bibliographies, methodology sections vs. details embedded in introductions. What's the most effective way to address these failures?

*Add few-shot examples* demonstrating extractions from documents with varied structures–showing how to identify citations in different formats and locate methodology details across section types.

171. Your extraction pipeline processes contracts that *frequently include amendments*. When a contract *contains both original terms and later amendments* (e.g., original clause specifies "30-day payment terms" while Amendment 1 changes this to "45 days"), the model inconsistently extracts one value or the other with no indication of which applies. What's the most effective approach to improve extraction accuracy for documents with amendments?

Redesign the schema so *amended fields capture multiple values*, each with source location and effective date.

172. You've *asked Claude Code to build a PDF* report generation feature. The initial implementation queries the database correctly, but the output has *formatting issues*: table columns are too narrow causing content truncation, dates display without proper formatting, and page break handling is incorrect. You've noticed these issues interact— changing column widths affects how dates render, and page breaks depend on content height. What's the most effective approach for iterating toward a working solution?

Address the column *width issue first* with specific measurements, verify it works, *then fix date formatting* within the corrected columns, then adjust page breaks— testing after each change.

173. *Your schema includes a skills: string[] field*. Production monitoring reveals three consistency issues: (1) compound phrases like "Python and SQL" are sometimes kept as one entry, sometimes split; (2) implied but unstated skills occasionally appear in extractions; (3) similar documents produce wildly different array lengths (5-10 vs 40+ entries). Your prompt currently says "*Extract all skills mentioned*." What's the most effective improvement?

*Add few-shot examples* demonstrating compound phrase handling, explicit mention criteria, and appropriate entry granularity.

174. An engineer who *just joined the team* asks the agent to help them understand the authentication and authorization architecture before making security improvements. The codebase has 800+ files across multiple services. What exploration strategy will most effectively build understanding, given Claude built-in tools and context limits?

*Use Grep* to find authentication *entry points*, *read those files*, then follow imports and function calls to map the auth flow incrementally.

175. You're implementing a new payment processing module that must follow your project's established patterns for database transactions, error handling, and audit logging. You've identified three existing modules that exemplify these patterns: db_utils.py, error_handlers.py, and audit_logger.py. This is a one-off integration task—these patterns are *well-documented in your team wiki* and *don't need additional project-level documentation*. What's the most effective approach?

*Use @references* to include the three modules directly in your prompt, giving Claude concrete code examples of the patterns to follow.

176. After expanding the agent's MCP tools with delivery-specific capabilities [apply_promo_code, update_delivery_address, reconcile_delivery], the total tool count has *grown from 1 to 7*. We have observed that the agent now shows tool selection accuracy has dropped from 86% to 71%. Log analysis reveals the majority of errors involve the agent selecting between semantically *overlapping tools* — calling issue_credit when process_refund was correct, and calling check_delivery_status when looking order_allready_returns_the_needed_data. Which approach structurally eliminates the semantic overlap identified in the error source?

*Consolidate semantically overlapping tools* – merge issue_credit and process_refund into a single handle_promotions tool with an action parameter and fold check_delivery_status into lookup_order with an optional include_tracking flag.

177. Your extraction system parses e-commerce product descriptions to extract specifications like dimensions, weight, and materials into JSON. Despite having a *well-defined schema*, the model inconsistently extracts the "materials" field–sometimes returning *"cotton blend", other times "Cotton/Polyester mix"*, and occasionally omitting the field when material information is clearly present in the source. What's the most effective way to improve extraction consistency?

*Add few-shot examples* showing 2-3 complete input-output pairs with standardized material description formats

178. Monitoring shows 12% of extractions fall Pydantic validation with specific errors like "expected float for quantity, got '2 to 3". *Retrying these requests without modification produces failures*. What's the most effective approach to recover from these validation failures?

*Send a follow-up request* including the validation error, asking the model to correct its output

179. Your extraction pipeline processes invoices and extracts *line items, tax amounts, and grand totals*. You discover that 8% of documents have extracted line item amounts that *don't sum to the extracted* grand total—the downstream accounting system has been detecting mismatches. What's the most effective improvement?

Add a *calculated_total* field where the model extracts line items independently, then validate totals alongside a is_total_consistent boolean flag for human review when values differ.

180. Your extraction system exposes three tools: `extract_fields`, whose schema-validated JSON output is written to your database, plus `lookup_vendor` and `flag_for_review`, which support operator questions and edge cases. *Every submitted document must produce an `extract_fields` record*. In testing, when an operator submits a document with a request like "extract this invoice and check whether the vendor already exists," Claude sometimes calls only `lookup_vendor` and never calls `extract_fields`, so no record is written. Which approach guarantees an `extract_fields` call for every submitted document while still allowing Claude to handle the rest of the operator's request?

*Set `tool_choice` to `{"type": "tool", "name": "extract_fields"}` on the first request after submission*, then return `tool_choice` to "auto" on subsequent turns so Claude can address the rest of the operator's request.
