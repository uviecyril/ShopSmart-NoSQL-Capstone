# ShopSmart – Smart Retail Store Analytics

## Student Information

- Student Name: Cyril Edemu
- Institution: Houston City College
- Course: ITDS 1374 – Introduction to NoSQL Databases
- Semester: Fall 2026
- Project Type: Individual Capstone Project
- Project Option: Smart Retail Store Analytics

## Project Overview

ShopSmart is a fictional online retail business specializing
in electronics and furniture. The project demonstrates how
four NoSQL database models can support different business
requirements in a modern e-commerce environment.

## Database Technologies

| Database | Model | Business Purpose |
|---|---|---|
| MongoDB Atlas | Document | Products, orders and reviews |
| Redis Cloud | Key-Value | Shopping carts and customer sessions |
| Apache Cassandra (Astra DB) | Column-Family | Daily sales and inventory |
| Neo4j AuraDB | Graph | Personalized product recommendations |

## Project Objectives

- Manage product catalogs and customer orders.
- Support real-time shopping carts and sessions.
- Analyze daily sales revenue.
- Monitor inventory and identify low-stock products.
- Generate personalized product recommendations.
- Demonstrate multi-model NoSQL architecture.
- Apply CRUD, indexing, aggregation and graph traversal.

## Data Modeling

- MongoDB: Flexible documents, embedding and referencing.
- Redis: Key-value structures and session expiration (TTL).
- Cassandra: Query-driven modeling, partition keys and
  clustering keys.
- Neo4j: Customer and product nodes connected through
  PURCHASED relationships.

## Project Results

- Daily sales revenue: $591.93
- Total units sold: 7
- Products analyzed: 3
- Graph customer nodes: 3
- Graph product nodes: 3
- Purchase relationships: 6
- Recommended product for Customer C001:
  Ergonomic Office Chair (P003)
- Recommendation score: 2
- Low-stock product: Ergonomic Office Chair
- Available stock: 8 units
- Reorder level: 10 units

## Integration Architecture

MongoDB manages product and order information.
Redis supports shopping carts and customer sessions.
Cassandra supports sales analytics and inventory monitoring.
Neo4j analyzes customer purchasing relationships and
generates product recommendations.

The databases were demonstrated independently using
related sample business data. Automated integration
and synchronization are proposed future enhancements.

## Repository Contents

The planned repository contents include:

- Data model diagrams
- MongoDB CRUD scripts and queries
- MongoDB aggregation pipelines and indexes
- Redis commands
- Cassandra CQL scripts
- Neo4j Cypher queries
- Sample datasets
- Supporting screenshots and query outputs
- Analytics report
- System architecture diagram
- Final project presentation
- Final project report
- Individual reflection

## Challenges and Lessons Learned

This project improved my understanding of NoSQL database
selection, data modeling, query optimization, aggregation,
inventory analytics and graph-based recommendations.

Working with four different database platforms helped me
understand their individual strengths and limitations.

## Responsible Use of AI

ChatGPT was used to assist with database concepts,
query development, troubleshooting and documentation.

AI-generated suggestions were reviewed and tested
through the respective database platforms.

## Future Enhancements

- Expand the sample dataset.
- Automate database integration.
- Develop a real-time analytics dashboard.
- Improve product recommendation algorithms.
- Implement automated inventory alerts.
- Strengthen database security and access control.

## Author

Cyril Edemu

Individual Project Developer

Houston City College – Fall 2026
