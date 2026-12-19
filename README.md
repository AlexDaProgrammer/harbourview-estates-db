# HarbourView Estates – Estate Agency Database

University of Portsmouth, M40095 Data Engineering & AI – Group Coursework 1 (2026), Group 78.

A PostgreSQL database for a fictional estate agency: branches, agents, owners, properties for sale and rent, clients and their requirements, viewings, offers and counter-offers, price history and maintenance requests.

**[Try the live demo](https://alexdaprogrammer.github.io/harbourview-estates-demo/)**: browse the data and run the queries in your browser ([demo code](https://github.com/AlexDaProgrammer/harbourview-estates-demo)).

## Contents

| Path | What it is |
|---|---|
| `SQL/Group78_cw1.txt` | Final script: CREATE TABLEs with constraints, sample data INSERTs, 4 business queries |
| `SQL/older drafts/` | Earlier versions of the script |
| `Sample data/` | Sample data sets (`HVE_sample_data_FINAL.sql` is the merged 448-row set) |
| `Report/Group78_cw1.pdf` | Final report: contribution statement, entities diagram, assumptions, ERD, data dictionary, queries with output, development tracker |
| `Report/Query outputs/` | psql output screenshots for the 4 business queries |
| `Diagrams/` | Initial entities diagram and Crow's Foot ERD (vector PDF and PNG) |
| `Report/*.docx` | Earlier snapshots of the report, assumptions and development tracker |

## Running it

On a fresh PostgreSQL database:

```
psql -d <database> -f "SQL/Group78_cw1.txt"
```

The script must run on an empty database, since the SERIAL IDs are expected to start at 1.

## Team

- Alex Papanastasiou ([@AlexDaProgrammer](https://github.com/AlexDaProgrammer))
- [@thisrayzixv](https://github.com/thisrayzixv)
- [@Zk782](https://github.com/Zk782)

## Copyright

© 2026 [@AlexDaProgrammer](https://github.com/AlexDaProgrammer), [@thisrayzixv](https://github.com/thisrayzixv) and [@Zk782](https://github.com/Zk782). All rights reserved in our original work. This project is public for viewing only. Please don't copy, reuse or submit any part of it without our permission.
