# SyncAid · TRINEX
**Individual contributions. Collective impact.**  
YUGMORA 2026 · Track 01 · Here, Together

A coordinator opens a venue room. Requesters describe shortages, providers offer stock, volunteers carry approved allocations, and recipients confirm delivery. The shared dashboard distinguishes potential supply, committed reservations and confirmed deliveries.

## Start here
Extract to a fresh folder. Read SETUP.md and run Start-SyncAid.cmd from Windows CMD. After startup open [the bundled web app](http://localhost:8082/) on the same laptop if the runner uses its default web port. For the demo, use separate browser profiles or phones. See DEMO.md for the three-minute sequence and STATUS.md for verification and limitations. DEPLOYMENT.md covers the Cloud handoff.

This is a separate recovery build from the Serverpod CLI 4.2.0 scaffold. The supplied materials describe an earlier implementation but do not include the Dart project or Cloud association. The available prototype used JavaScript. No previous deployment has been changed. Preserve the existing project and its migration history.

## How a change reaches the room
1. Flutter passes a typed operation through the generated client. The Serverpod authentication handler maps an opaque bearer token to a seven-day guest identity. The server stores a digest. Nicknames are labels.
2. The endpoint locks the room row in a PostgreSQL transaction. It checks membership, role, ownership, state and the operation nonce. Activity and the room revision change in the same commit.
3. Matching considers approved requests by priority then arrival, or arrival alone. Each category fixes its unit and loan policy. The engine prefers local lots, then older lots. Provisional quantities prevent reuse. Only approval at the current revision reserves the entire proposal.
4. A Serverpod streaming endpoint checks the committed database revision every 350 ms. It sends a fresh authorized snapshot only on initial subscription or change. Riverpod consumes the stream and rejects older revisions. Reconnection starts with current state. No browser polling is used.
5. A claimed task remains reserved through pickup. Only the requester can create a receipt. Reports freeze the task. A verified loan return makes stock available again while preserving the historic receipt.

## Storage and scope
Room settings, categories, zones, supply, needs, tasks, receipts, loans, reports and activity use typed nested Serverpod records stored in PostgreSQL JSON columns within one room. The room is the consistency boundary. Membership, credentials, invitations and operation keys have separate tables and unique indexes. The room-level lock simplifies correctness at the cost of throughput in very busy rooms. Current snapshots contain the whole operational history.

All active members can see room operations, nicknames, notes and reports. Use fictional information. The directory shows public room metadata only. A private link is a reusable, role-specific invitation for four hours. Issuing its replacement invalidates the previous link. Exiting the screen preserves membership. The guest token belongs to the browser profile or app install. Keep the coordinator's storage intact. No recovery by nickname.

This prototype is for supervised demonstrations. It does not provide emergency dispatch or clinical triage.
