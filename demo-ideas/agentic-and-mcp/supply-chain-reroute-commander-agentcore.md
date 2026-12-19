# Supply Chain Reroute Commander

*Format: Series · Demo hook: A port-closure webhook fires, three specialist agents negotiate an emergency reroute in real time, and Policy auto-approves under $50k while halting a $78k air-freight charter for human sign-off.*

I want to build an event-driven operations dashboard built on Bedrock AgentCore Gateway, Policy, and Memory that reacts the second a simulated port-closure or weather-disruption webhook hits. Triggering an incident spins up three collaborating agents: a Logistics agent hunting alternate sea/rail/air routes, a Force-Majeure Legal agent scanning active supplier SLAs and penalty clauses, and a Finance agent calculating freight surcharges against late-delivery penalties.

The magic on camera is seeing all three AgentCore primitives work together. Gateway exposes mock ERP, carrier-booking, and contract tools cleanly; Policy enforces a hard $50,000 auto-approval ceiling so small reroutes execute immediately while anything over budget pauses for human-in-the-loop sign-off; and cross-session Memory lets the Logistics agent remember that a specific carrier blew a cold-chain SLA two months ago and deprioritize them automatically—even though they look cheapest on paper today.

There are gnarly edge cases to design around: stopping agents from accidentally splitting one $70k reroute into two $35k bookings to slip past the Policy cap (the guardrail has to track cumulative incident spend), resolving deadlocks when Legal's notice window conflicts with a carrier quote expiring in minutes, handling duplicate webhook deliveries idempotently, and ensuring old carrier memories inform decisions without blindly overriding fresh capacity constraints.
