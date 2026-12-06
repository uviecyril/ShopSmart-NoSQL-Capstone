# ShopSmart – Integration Architecture

**Student:** Cyril Edemu  
**Institution:** Houston City College  
**Course:** ITDS 1374 – Introduction to NoSQL Databases  
**Semester:** Fall 2026  
**Project Type:** Individual Capstone Project  

## 1. Architecture Overview

ShopSmart is a fictional online retail store that uses four
NoSQL database models to address different business requirements.

The proposed architecture demonstrates how MongoDB, Redis,
Cassandra, and Neo4j can work together to support an
e-commerce application.

## 2. System Architecture Diagram

```mermaid
flowchart TD
    A[ShopSmart Customers] --> B[ShopSmart Website]
    B <--> C[Backend Application API]

    C <--> D[MongoDB Atlas]
    C <--> E[Redis Cloud]
    C <--> F[Cassandra Astra DB]
    C <--> G[Neo4j AuraDB]

    D --> H[Products, Orders and Reviews]
    E --> I[Shopping Carts and Sessions]
    F --> J[Sales and Inventory Analytics]
    G --> K[Personalized Recommendations]

    D -.-> L[Proposed Order Event Service]
    L -.-> F
    L -.-> G

    style A fill:#e2e8f0,color:#000
    style B fill:#bfdbfe,color:#000
    style C fill:#93c5fd,color:#000
    style D fill:#86efac,color:#000
    style E fill:#fca5a5,color:#000
    style F fill:#7dd3fc,color:#000
    style G fill:#d8b4fe,color:#000
    style L fill:#fde68a,color:#000
```

## 3. Database Responsibilities

| Database | Model | Business Responsibility |
|---|---|---|
| MongoDB Atlas | Document | Product catalogs, orders and reviews |
| Redis Cloud | Key-Value | Shopping carts and customer sessions |
| Cassandra Astra DB | Column-Family | Sales and inventory analytics |
| Neo4j AuraDB | Graph | Personalized product recommendations |

## 4. Proposed Data Flow

### Stage 1: Customer Browsing

Customers visit the ShopSmart website and browse products.
The application retrieves product information from MongoDB.

### Stage 2: Shopping Cart Management

When customers add products to their shopping carts,
Redis stores product IDs and quantities.

Redis supports fast cart updates and automatic session
expiration using Time-to-Live (TTL).

### Stage 3: Order Processing

When a customer completes a purchase, the application
validates the cart and saves the order in MongoDB.

MongoDB maintains the persistent order information.

### Stage 4: Sales and Inventory Analytics

Completed order events would be processed by an application
service and written into Cassandra.

Cassandra supports query-driven tables such as:

- orders_by_customer
- orders_by_product
- orders_by_day

These tables support efficient sales reporting and
inventory-related analysis.

### Stage 5: Product Recommendations

Completed purchases would also be recorded in Neo4j
as PURCHASED relationships between customers and products.

Neo4j identifies customers with similar purchasing
behavior and recommends products.

For example, Customer C001 receives a recommendation
for the Ergonomic Office Chair (P003) with a
recommendation score of 2 in the demonstration.

## 5. Integration Workflow

```mermaid
flowchart TD
    A[Customer Browses Products] --> B[Retrieve Products from MongoDB]
    B --> C[Add Products to Redis Cart]
    C --> D[Customer Checkout]
    D --> E[Validate Cart and Save Order in MongoDB]
    E --> F[Publish Completed Order Event]
    F --> G[Update Cassandra Sales Records]
    F --> H[Update Neo4j Purchase Relationships]
    E --> I[Clear Completed Redis Cart]
    G --> J[Business Analytics]
    H --> K[Personalized Recommendations]
```

## 6. Benefits of the Architecture

- Flexible document storage using MongoDB.
- Fast shopping cart operations using Redis.
- Scalable sales analytics using Cassandra.
- Relationship-based recommendations using Neo4j.
- Specialized database models for different business needs.
- Improved scalability and separation of responsibilities.

## 7. Project Scope and Limitations

The four databases were demonstrated individually as
part of the ShopSmart capstone project.

The integration architecture represents a proposed
real-world solution rather than a fully connected
production application.

Common customer and product identifiers illustrate
how records could be linked across the databases.

Automatic synchronization of transactions across all
four databases was not implemented or verified.

## 8. Future Enhancements

- Develop a unified ShopSmart website.
- Implement backend API integration.
- Automate data synchronization between databases.
- Introduce event-driven processing using Apache Kafka.
- Expand customer and transaction datasets.
- Develop real-time business intelligence dashboards.
- Improve recommendation algorithms.
- Implement authentication and database security.

## 9. Conclusion

The ShopSmart architecture demonstrates how multiple
NoSQL database technologies can complement each other
within a modern e-commerce environment.

Each database was selected according to its strengths
and specific business requirements.

The proposed architecture supports flexible data storage,
fast customer interactions, scalable analytics, and
personalized product recommendations.
