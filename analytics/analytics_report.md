# ShopSmart – Analytics Report

## Student Information

- Student Name: Cyril Edemu
- Institution: Houston City College
- Course: ITDS 1374 – Introduction to NoSQL Databases
- Semester: Fall 2026
- Project Type: Individual Capstone Project

## 1. Introduction

ShopSmart is a fictional e-commerce business specializing in electronics and furniture. This analytics report demonstrates how four NoSQL database technologies can support retail analytics, customer behavior analysis, inventory management, and personalized product recommendations.

## 2. MongoDB Atlas – Retail Analytics

MongoDB supports flexible document storage and aggregation pipelines for analyzing retail business data.

### Analytics Operations

- Product catalog analysis
- Product filtering by category and price
- Customer order analysis
- Sales aggregation
- Regional sales analysis
- Product review and rating analysis
- Indexing for improved query performance

### Business Benefits

- Identify popular product categories.
- Evaluate sales performance across regions.
- Understand customer purchasing behavior.
- Analyze customer satisfaction through product reviews.
- Improve product search efficiency through indexing.

## 3. Redis Cloud – Real-Time Analytics

Redis provides fast key-value storage for shopping carts and customer sessions.

### Operations

- Create shopping carts for customers C001, C002, and C003.
- Retrieve customer shopping cart information.
- Manage customer session information.
- Configure Time to Live (TTL) for temporary sessions.
- Monitor available Redis keys.

### Business Benefits

- Fast shopping cart retrieval.
- Improved customer shopping experience.
- Automatic expiration of temporary sessions.
- Reduced workload on persistent databases.

## 4. Apache Cassandra – Sales and Inventory Analytics

Cassandra supports query-driven data modeling for scalable sales and inventory management.

### Analytics Operations

- Daily sales tracking
- Product inventory monitoring
- Sales and inventory analysis
- Query-driven table design
- Partition key-based data retrieval

### Business Benefits

- Monitor daily sales performance.
- Identify products requiring inventory replenishment.
- Support high-volume retail transactions.
- Improve scalability and data availability.

## 5. Neo4j – Customer and Product Analytics

Neo4j uses graph nodes and relationships to represent customers, products, and purchasing behavior.

### Analytics Operations

- Customer node creation
- Product node creation
- Purchase relationship creation
- Graph traversal
- Personalized product recommendations
- Product popularity analysis

### Sample Transaction Dataset

| Transaction ID | Customer ID | Product ID |
|---|---|---|
| T001 | C001 | P001 |
| T002 | C001 | P002 |
| T003 | C002 | P001 |
| T004 | C002 | P003 |
| T005 | C003 | P002 |
| T006 | C003 | P003 |

### Product Popularity Analysis

| Product ID | Purchase Count |
|---|---:|
| P001 | 2 |
| P002 | 2 |
| P003 | 2 |

All three products have equal popularity in the sample transaction dataset.

### Customer Recommendation Analysis

Customer C001 purchased products P001 and P002.

Customer C002 shares an interest in P001, while customer C003 shares an interest in P002.

Both C002 and C003 purchased P003. Therefore, P003 is a potential product recommendation for C001.

Using the number of distinct similar customers as the recommendation score:

- Recommended Product: P003
- Recommendation Score: 2

This example demonstrates collaborative filtering through graph relationships.

## 6. Combined Analytics Summary

| Database | Analytics Function | Business Value |
|---|---|---|
| MongoDB | Sales and review analytics | Business intelligence |
| Redis | Shopping carts and sessions | Real-time performance |
| Cassandra | Daily sales and inventory | Scalability and availability |
| Neo4j | Product recommendations | Customer personalization |

## 7. Business Recommendations

- Use sales aggregation to identify high-performing products.
- Monitor inventory levels to reduce product shortages.
- Use graph-based recommendations to encourage additional purchases.
- Maintain appropriate session expiration policies in Redis.
- Use customer reviews to improve product quality and customer satisfaction.
- Expand the dataset to improve the reliability of analytical insights.

## 8. Limitations and Future Enhancements

The project uses a small sample dataset for educational purposes. The four database technologies demonstrate complementary business functions.

Future enhancements include:

- Expanding customer and transaction datasets.
- Automating data synchronization across databases.
- Developing a real-time analytics dashboard.
- Implementing machine learning for demand forecasting.
- Improving recommendation algorithms.
- Conducting database performance and scalability testing.
- Strengthening security and access controls.

## 9. Supporting Evidence

Database implementation screenshots and query outputs are available in the [screenshots folder](../screenshots/).

Additional project resources:

- [MongoDB Queries](../mongodb/)
- [Redis Commands](../redis/)
- [Cassandra Queries](../cassandra/)
- [Neo4j Queries](../neo4j/)
- [Sample Datasets](../datasets/)
- [Data Models and Architecture](../diagrams/)

## 10. Conclusion

The ShopSmart project demonstrates how multiple NoSQL database models can address different business requirements within an e-commerce environment.

MongoDB provides flexible document storage and aggregation capabilities. Redis supports fast shopping cart and session operations. Cassandra provides scalable sales and inventory management, while Neo4j supports relationship-based analytics and personalized product recommendations.

Together, these technologies illustrate the benefits of a multi-model NoSQL architecture for modern retail businesses.
