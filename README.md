# BSAN 726: Enterprise Data Management

Code I wrote for BSAN 726, Enterprise Data Management, at the University of Kansas (Fall 2026).
The repository covers SQL in Oracle, a small star schema data warehouse, a graph database in Neo4j,
and Apache Spark in Google Colab.

## Contents

| Folder | What's inside |
| --- | --- |
| `sql/purchase_database.sql` | Tables, keys and constraints for a small PURCHASE database, plus business queries |
| `sql/data_quality_audit.sql` | SQL checks for data-quality problems: inconsistent text, prices below cost and totals that don't match a whole quantity |
| `sql/team_sales_double_count.sql` | How I found and fixed a query that counted some sales twice after a join |
| `sql/sales_data_warehouse.sql` | A star schema warehouse (one fact table, three dimensions) built from the PURCHASE database, with reconciliation checks |
| `neo4j/trade_network.cypher` | Loading and querying a 2017 international trade network in Neo4j |
| `spark/spark_sql.py` | PySpark and Spark SQL in Google Colab, including fixing a revenue column read as text |

## Tools

Oracle SQL, Neo4j (Cypher), PySpark in Google Colab.

## Reflection essay

My reflection essay for the course, *From Messy Files to Real Answers: What I Learned in Enterprise Data Management*,
was shared as a PDF in the course Microsoft Teams channel.

## Notes

This repository holds only my own code. It does not include assignment questions, exam material or non-public data.
The Neo4j and Spark examples load public data from GitHub (the
[InternationalTrade2017](https://github.com/KarAnalytics/InternationalTrade2017) network and the
[seaborn-data](https://github.com/mwaskom/seaborn-data) diamonds file).
