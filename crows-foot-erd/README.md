# Crow's Foot ER Diagrams — Demo Files

Files from the video **Crow's Foot ER Diagrams Explained (+ Free Tools to Draw Them)**.

📺 Watch: https://www.youtube.com/watch?v=fQE77O53o7E

## The example: a small online store

> Customers place orders. Each order contains one or more products, and a product can show up on many orders. We need to know how many of each product were on an order.

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : "appears on"

    CUSTOMERS {
        int customer_id PK
        string name
        string email
        string city
    }
    ORDERS {
        int order_id PK
        date order_date
        int customer_id FK
    }
    PRODUCTS {
        int product_id PK
        string name
        decimal price
    }
    ORDER_ITEMS {
        int order_id PK, FK
        int product_id PK, FK
        int quantity
    }
```

_GitHub draws the diagram above automatically from Mermaid text. That's the "diagrams as code" idea from the video._

## Files

| File | What it is | Where to use it |
|---|---|---|
| [`store-schema.sql`](store-schema.sql) | CREATE TABLE statements for the store | draw.io (Arrange → Insert → Advanced → SQL) or MySQL Workbench |
| [`store-erd.mmd`](store-erd.mmd) | The same diagram in Mermaid syntax | [mermaid.live](https://mermaid.live) or any GitHub Markdown file |

## Crow's foot cheat sheet

| Line end | Mermaid | Meaning |
|---|---|---|
| Two bars | `\|\|` | Exactly one |
| Circle + bar | `o\|` / `\|o` | Zero or one |
| Bar + crow's foot | `\|{` / `}\|` | One or many |
| Circle + crow's foot | `o{` / `}o` | Zero or many |

The symbol **closest to the box** is the maximum, and the one **just inside it** is the minimum.

## Build one in 7 steps

1. **Entities:** find the nouns (customers, orders, products).
2. **Attributes + primary key:** the facts you store, plus a unique ID.
3. **Relationships:** find the verbs (customers *place* orders).
4. **Cardinality:** set the minimum and maximum on both ends of every line.
5. **Many-to-many:** split it with a junction table (`order_items`).
6. **Foreign keys:** they always go on the "many" (crow's foot) side.
7. **Read it back:** say every relationship as a sentence, in both directions.

## Free tools from the video

| Tool | Style | Install? |
|---|---|---|
| [draw.io / diagrams.net](https://app.diagrams.net) | Drag and drop | No, runs in the browser |
| [Mermaid Live Editor](https://mermaid.live) | Diagrams as code | No, runs in the browser |
| [MySQL Workbench](https://dev.mysql.com/downloads/workbench/) | Reverse-engineer a real database | Free download |
| [DBeaver Community](https://dbeaver.io) | ER view of any connected database | Free download |
| [pgAdmin](https://www.pgadmin.org) | Built-in ERD tool for PostgreSQL | Free download |
| [dbdiagram.io](https://dbdiagram.io) | Text to diagram | Free tier |
| [PlantUML](https://plantuml.com/ie-diagram) | Diagrams as code | Free |

## Try it yourself

Add a **reviews** table: a customer can write zero or many reviews, and each review is about exactly one product. Where do the foreign keys go? Draw it, then compare your answer in the comments of the video.
