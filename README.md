# DotNetFence-SemanticKernel-Demo

Companion demo for **Adding Deterministic Guardrails to Semantic Kernel in .NET**. It is an offline illustration, not a production application.

## Run in Visual Studio

1. Open `DataFence-SemanticKernel-Demo.sln`, restore packages if prompted, and press **Ctrl+F5**.
2. Press any key to exit. The pause requires interactive console input.

The project targets .NET 8 and .NET 10 and uses the `DotNetFence.AgentShield`, `DotNetFence.Guardrails`, `DotNetFence.RagGuard`, and `DotNetFence.OutputGuard` NuGet packages. DotNetFence Guardrails requires a license or active trial; OutputGuard is free. No model key or database is required. The sample uses Semantic Kernel APIs; Semantic Kernel itself brings Microsoft.Extensions.AI as a transitive dependency.

## One request

The customer asks to see their order IDs.

1. The Semantic Kernel prompt filter validates the question with Guardrails.
2. The host invokes `Database.ExecuteQuery`, which validates and submits the SQL through Guardrails and returns its `DataTable`.
3. The demo shows the combined response before and after OutputGuard masks the example email address. Formatted masking keeps the first character and domain visible.

`DemoChatService.cs` is a scripted offline chat stand-in, not a real model. It does not generate SQL or call tools; the host supplies and invokes the example query. `DemoDatabase.cs` is an offline database connection stub: it returns two simulated rows for that query and rejects other queries. No real database is queried. The user is simulated, and the email is an example. The unmasked response is displayed only to illustrate masking; never display real sensitive data this way.

## Boundaries

The sample is non-streaming and text-only. A production application needs authenticated per-request identity, parameterized queries, database-enforced authorization and data isolation, a read-only database identity, and integration tests. Guardrails checks do not replace database security or detect every attack.


