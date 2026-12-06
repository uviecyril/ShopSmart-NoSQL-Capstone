# ShopSmart – NoSQL Data Model Diagrams

**Student:** Cyril Edemu  
**Course:** ITDS 1374 – Introduction to NoSQL Databases  
**Institution:** Houston City College  
**Semester:** Fall 2026  
**Project Type:** Individual Capstone Project  

## 1. MongoDB – Document Data Model

MongoDB supports flexible document structures for product catalogs,
customer orders, and product reviews.

```mermaid
flowchart TD
    A[ShopSmartDB] --> B[Products Collection]
    A --> C[Orders Collection]
    A --> D[Reviews Collection]
    B --> E[Product ID, Name, Category, Price]
    C --> F[Order ID, Customer ID, Order Date]
    C --> G[Embedded Order Items]
    G --> H[Product ID, Quantity, Price]
    D --> I[Review ID, Product ID, Rating, Comment]
    G -. Product Reference .-> B
    D -. Product Reference .-> B
```

### Modeling Decisions

- Product information is stored in flexible documents.
- Order items can be embedded within order documents.
- Product IDs provide references between collections.
- Indexes support efficient product and order searches.
- Aggregation pipelines support business analytics.

## 2. Redis – Key-Value Data Model

Redis supports fast shopping cart operations and temporary
customer session management.

```mermaid
flowchart LR
    A[Redis Cloud] --> B[cart:C001]
    A --> C[cart:C002]
    A --> D[cart:C003]
    A --> E[Customer Sessions]
    B --> F[Product IDs and Quantities]
    C --> G[Product IDs and Quantities]
    D --> H[Product IDs and Quantities]
    E --> I[Session Data]
    I --> J[TTL Expiration]
```

### Modeling Decisions

- Customer IDs identify individual shopping carts.
- Key-value operations support fast data retrieval.
- Cart quantities can be updated in real time.
- Time-to-Live TTL supports automatic session expiration.

## 3. Cassandra – Column-Family Data Model

Cassandra uses query-driven modeling to support sales
and order analytics.

```mermaid
flowchart TD
    A[Cassandra Database] --> B[orders_by_customer]
    A --> C[orders_by_product]
    A --> D[orders_by_day]
    B --> E[Partition Key: customer_id]
    C --> F[Partition Key: product_id]
    D --> G[Partition Key: order_date]
    E --> H[Clustering Key: order_time]
    F --> I[Clustering Key: order_time]
    G --> J[Clustering Key: order_time]
```

### Modeling Decisions

- Tables are designed according to access patterns.
- Partition keys determine how records are distributed.
- Clustering keys organize records within partitions.
- Denormalization supports efficient query execution.
- Order timestamps support chronological retrieval.

## 4. Neo4j – Graph Data Model

Neo4j represents customers and products as nodes connected
through PURCHASED relationships.

```mermaid
flowchart LR
    C1((Customer C001))
    C2((Customer C002))
    C3((Customer C003))

    P1((Wireless Mouse P001))
    P2((Mechanical Keyboard P002))
    P3((Ergonomic Office Chair P003))

    C1 -->|PURCHASED| P1
    C1 -->|PURCHASED| P2
    C2 -->|PURCHASED| P1
    C2 -->|PURCHASED| P3
    C3 -->|PURCHASED| P2
    C3 -->|PURCHASED| P3

    style C1 fill:#ffb3cf,color:#000
    style C2 fill:#ffb3cf,color:#000
    style C3 fill:#ffb3cf,color:#000
    style P1 fill:#d8b4fe,color:#000
    style P2 fill:#d8b4fe,color:#000
    style P3 fill:#d8b4fe,color:#000
```

### Modeling Decisions

- Customers and products are represented as nodes.
- PURCHASED relationships represent customer purchases.
- Graph traversal identifies similar purchasing behavior.
- Products purchased by similar customers can be recommended.

### Recommendation Result

Customer C001 purchased a Wireless Mouse and a Mechanical Keyboard.

The Ergonomic Office Chair (P003) is recommended because
Customer C002 and Customer C003 purchased it and share
purchasing interests with Customer C001.

Recommendation Score: 2

## 5. Database Model Summary

| Database | Data Model | Business Purpose |
|---|---|---|
| MongoDB | Document | Products, orders, and reviews |
| Redis | Key-Value | Shopping carts and sessions |
| Cassandra | Column-Family | Sales and order analytics |
| Neo4j | Graph | Personalized recommendations |

## 6. Conclusion

ShopSmart demonstrates how four different NoSQL database
models can address different business requirements within
an e-commerce environment.

The databases are demonstrated individually. Full application
integration is proposed as a future enhancement.
