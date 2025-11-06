# Bi-Directional Sync Flow

```mermaid
flowchart LR
    subgraph Sources
        R[Apple Reminders]
        M[Microsoft To Do]
        F[Feishu Bitable]
    end

    R -->|poll changes| N[Normalize TaskItem]
    M -->|poll changes| N
    F -->|poll changes| N

    N --> C[Sync Coordinator]
    C --> S[(Mapping Store)]

    C -->|upsert| F
    C -->|upsert| R
    C -->|upsert| M

    F -.->|webhook/poll| N
    R -.->|change token| N
    M -.->|delta query| N
```

## Key Stages
- **Change Capture**: poll each source (EventKit change tokens, Graph delta queries, Bitable list/webhooks) to detect create/update/delete events.
- **Normalization**: convert source payloads into a canonical `TaskItem` structure with metadata (source ID, version, lastModified).
- **Sync Coordinator**: reconcile the inbound change with the mapping store, resolve conflicts, and decide which systems need updates.
- **Mapping Store**: persist cross-system IDs (Reminders, Graph, Feishu), checksums, timestamps, and attachment tokens to avoid duplicate work.
- **Propagation**: for each affected system:
  - Create if no corresponding ID exists.
  - Update when checksum/version differs.
  - Delete when source deletion is authoritative.
  Apply updates to Feishu first (primary audit trail), then mirror back to Reminders and To Do.
- **Error Handling**: wrap API calls with retries/backoff, log failures, queue retries for the next sync cycle.
- **Scheduling**: run the loop on an interval (e.g. 60s) with manual trigger support; respect API rate limits by batching operations.
