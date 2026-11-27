# The data engineering picture

Source checkpoint: [fundamentals, 00:11:01](https://www.youtube.com/watch?v=ol9_NnC9-cc&t=661s) to [SQL introduction, 00:47:22](https://www.youtube.com/watch?v=ol9_NnC9-cc&t=2842s). These are my summaries of the concepts, not a transcript.

## What a data engineer makes possible

A source system creates data while doing its own job: processing payments, recording events, or managing an application. Analytics needs that data in a form people can trust and query. Engineering connects those two worlds by moving, storing, cleaning and serving data reliably.

```mermaid
flowchart LR
    G[Generation: application or event] --> I[Ingestion: bring data in]
    I --> T[Transformation: clean and organise]
    T --> S[Serving: analytics, dashboards, ML]
    ST[(Storage layer)] --- I
    ST --- T
    ST --- S
```

Storage supports ingestion, transformation and serving; it is not something that only happens at the end. A report is useful only if I can explain where the data came from, what changed, and when it was updated.

## Choosing how to store data

| Concept | My working understanding | A question to ask |
| --- | --- | --- |
| Data warehouse | Curated, structured data organised for analytical queries | Which definitions and relationships should reporting share? |
| Data lake | Files holding raw or processed structured, semi-structured and unstructured data | Can I find, govern and interpret these files? |
| Lakehouse | Lake storage combined with table-management and analytical capabilities | What guarantees and query tools does the implementation provide? |

These describe architectural approaches. A product name by itself does not tell me whether the data is clean or well governed.

## Ingestion: batch or streaming?

Batch collects a chunk at intervals, such as a daily export. Streaming handles events continuously or with low delay. The choice starts with the required freshness and operational cost: a daily report may not need streaming, while an alert may need much faster updates. Neither approach automatically guarantees complete or correct data.

## Transformations and layers

Cleaning might mean standardising types, resolving missing values, removing confirmed duplicates, or applying a shared business definition. A useful conceptual layering is:

```mermaid
flowchart LR
    B[Bronze: raw, traceable input] --> S[Silver: cleaned and conformed]
    S --> G[Gold: purpose-built reporting tables]
```

Keeping the raw input makes it easier to investigate a mistake or rebuild a later layer. These layers are an architectural idea from the lesson, not databases that this repository has implemented.

## ETL and ELT

```mermaid
flowchart LR
    subgraph ETL
        A[Extract] --> B[Transform before target load] --> C[Load into target]
    end
    subgraph ELT
        D[Extract] --> E[Load into target] --> F[Transform in target]
    end
```

The key difference is where transformation happens relative to loading into the target system. ELT can keep a raw loaded layer and use the target's compute. ETL can transform before the final target receives the data. Requirements, constraints and available tools determine which is appropriate.

## Four undercurrent groups discussed in this video

Source: [00:35:16](https://www.youtube.com/watch?v=ol9_NnC9-cc&t=2116s).

| Group | What I want to remember |
| --- | --- |
| Orchestration | Coordinate task order, scheduling, retries and failures. In a DAG, arrows express dependencies and there are no dependency cycles. A task can still be retried. |
| Software engineering | Use readable code, version control, tests and maintainable changes. Git and terminal skills support this work. |
| DataOps | Automate routine work, observe data and jobs, and respond to failures. CI checks changes; delivery/deployment practices help release them consistently. |
| Architecture | Decide how components fit together while considering reliability, cost, security and the actual users' needs. |

This is the video's grouping, not a claim that every framework uses the same list.

## Tool names versus tools I have used here

The lesson's [skills discussion, 00:42:42](https://www.youtube.com/watch?v=ol9_NnC9-cc&t=2562s) puts SQL, Python and cloud foundations in context, along with Git and the terminal. It also introduces names such as dbt, Airflow, Spark and Kafka. Knowing why a tool exists is different from having practical experience with it.

At this checkpoint my hands-on work is SQL in **MotherDuck**, with **DuckDB** used to reproduce it offline. DuckDB is the embedded analytical engine; MotherDuck is a cloud service using DuckDB. The local installation and VS Code chapters come later.
