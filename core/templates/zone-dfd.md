# DFD: <zone name>

## Conventions
- Rectangle: external entity (person, system outside the zone)
- Rounded box: process (a job or service that changes data)
- Cylinder: data store (bucket, table, queue)
- Arrow: data flow, labelled with **what** moves and **how**
- Dashed boundary: trust or zone boundary

## Diagram
```mermaid
flowchart LR
  subgraph prev[Previous zone]
    in[(Input store)]
  end
  subgraph this[This zone]
    p1(Process 1)
    s1[(Store 1)]
    p1 -->|writes Iceberg table via Glue catalog| s1
  end
  subgraph next[Next zone]
    out(Consumer process)
  end
  ext[External entity] -->|files over HTTPS| p1
  in -->|reads partitions by watermark| p1
  s1 -->|reads| out
```

## Flows
| # | From | To | Data | Mechanism | Frequency | Controls (auth, encryption) |
|---|---|---|---|---|---|---|
| 1 | | | | | | |

## Stores
| Store | Contents | Format | Access role |
|---|---|---|---|

## Processes
| Process | Input | Output | Failure behaviour |
|---|---|---|---|

## Validation status
Diagram syntax checked: yes/no.
