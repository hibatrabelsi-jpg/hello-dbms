# Hello DBMS+

## Project context
School project at La Plateforme: a technology watch on data and databases, SQL exercises, and a carbon footprint calculator built with Flask.

---

# Part 1 — Technology watch

## A. What is data?

**Data** is a raw element (a number, a word, a date, an image…) used as a starting point for reasoning. On its own it means little; once processed and put in context, it becomes **information**.

> 🍰 **Metaphor:** data are the ingredients (flour, eggs, sugar), information is the cake.
> "38.5" is data. "The patient has a 38.5 °C fever" is information.

```mermaid
flowchart LR
    A[Raw data<br/>38.5] --> B[Processing<br/>adding context] --> C[Information<br/>the patient has a fever] --> D[Decision<br/>see a doctor]
```

### What forms can data take?

| Form | Metaphor | Examples |
|---|---|---|
| **Structured** | A chest of drawers with labelled drawers | Excel sheet, SQL table |
| **Semi-structured** | Labelled boxes with varying contents | JSON, XML, e-mail |
| **Unstructured** | Clothes piled on the bed | Photos, videos, audio, social media posts |

Data can also be:
- **Quantitative**: a number you can calculate with (age, price, population)
- **Qualitative**: a category (colour, country, grade A/B/C)


## B. Data quality criteria

Poor-quality data leads to poor decisions: **"garbage in, garbage out"**. Data quality is measured with six main criteria.

> 📒 **Metaphor:** think of the contact list on your phone. If a number is wrong, missing, outdated or saved twice, you can't call the right person.

| Criterion | Question it answers | Example of a problem (contact list) |
|---|---|---|
| **Accuracy** | Is it true? | Sarah's phone number is wrong |
| **Completeness** | Is anything missing? | "Marc" has no phone number |
| **Consistency** | Is it the same everywhere? | Dates written "06/12/2026" in one place, "2026-12-06" in another |
| **Timeliness** | Is it up to date? | An old address from before someone moved |
| **Validity** | Does it follow the expected format/rules? | An e-mail without "@", an age of -5 |
| **Uniqueness** | Are there duplicates? | "Sarah" is saved twice |

```mermaid
flowchart LR
    A[Raw data] --> B{Quality checks}
    B -->|accurate, complete,<br/>consistent, up to date,<br/>valid, unique| C[Reliable data ✅]
    B -->|errors found| D[Cleaning:<br/>fix, fill, remove duplicates]
    D --> B
```


## C. Data Lake, Data Warehouse and Lakehouse

> 💧 **Metaphor:** a **Data Lake** is a lake (raw water from everywhere), a **Data Warehouse** is bottled water in a supermarket (filtered, labelled, ready to drink), and a **Lakehouse** is a bottling plant built on the shore of the lake.

### Data Warehouse
Stores **cleaned, structured** data (tables) for reporting and dashboards. Data is organised **before** it is stored (**schema-on-write**).
*Examples: Snowflake, Google BigQuery, Amazon Redshift.*

```mermaid
flowchart LR
    A[Sales app] --> E[ETL<br/>clean + structure]
    B[CRM] --> E
    E --> W[(Data Warehouse<br/>clean tables)]
    W --> R[Reports & dashboards<br/>SQL / BI]
```

### Data Lake
Stores **all kinds of raw data** (tables, images, logs, JSON…) cheaply, as they arrive. Data is organised only **when it is read** (**schema-on-read**). Without governance it can turn into a **"data swamp"**.
*Examples: Amazon S3, Azure Data Lake Storage.*

```mermaid
flowchart LR
    A[Tables] --> L[(Data Lake<br/>raw data, any format)]
    B[Images / videos] --> L
    C[Logs / JSON] --> L
    L --> D[Data science<br/>& machine learning]
```

### Lakehouse
Combines both: the **cheap, flexible storage** of a lake with the **structure and reliability** of a warehouse (SQL, ACID transactions). One single copy of the data serves both BI and machine learning.
*Examples: Databricks (Delta Lake), Apache Iceberg.*

```mermaid
flowchart LR
    A[All data sources] --> L[(Lakehouse<br/>raw storage + management layer)]
    L --> R[Reports & dashboards]
    L --> M[Machine learning]
```

### Comparison

| | Data Warehouse | Data Lake | Lakehouse |
|---|---|---|---|
| **Data type** | Structured only | Everything (raw) | Everything |
| **When is data organised?** | Before storing (schema-on-write) | When reading (schema-on-read) | Both |
| **Main users** | Business analysts | Data scientists | Both |
| **Cost** | High | Low | Low to medium |
| **Main risk** | Rigid, expensive | Becoming a "data swamp" | More complex to set up |


## D. Database Management Systems (DBMS)

A **DBMS** (*DataBase Management System*) is the **software** that sits between users and the data. It stores, retrieves, protects and backs up the data, so that nobody has to handle the raw files directly.

> 📚 **Metaphor:** the **database** is the library (shelves full of books), the **data** are the books, and the **DBMS** is the **librarian**. You never search the storage room yourself: you ask the librarian (a SQL query), who finds the book, checks your library card, and makes sure two people don't grab the same book at once.

```mermaid
flowchart LR
    U1[👩‍💻 User] -->|SQL query| S
    U2[📱 Application] -->|SQL query| S
    S[DBMS<br/>the librarian] <--> D[(Database<br/>the shelves)]
    S -->|result| U1
```

### The 5 roles of a DBMS

| Role | What it does | Library equivalent |
|---|---|---|
| **Storage** | Organises data on disk | Shelving books in the right section |
| **Querying** | Finds data quickly on request | Finding a book from its reference |
| **Security** | Controls who can read or modify | Checking your library card |
| **Concurrency** | Lets many users work at the same time | Handling a queue of readers |
| **Backup & recovery** | Saves copies, restores after a crash | Keeping a copy of the catalogue |

### Examples of DBMS

| DBMS | Type | Typical use |
|---|---|---|
| **MySQL** | Relational | Websites (WordPress) |
| **PostgreSQL** | Relational | Robust applications, data projects |
| **SQLite** | Relational (single file) | Mobile apps, small projects |
| **Oracle / SQL Server** | Relational | Large companies, banks |
| **MongoDB** | NoSQL (documents) | Flexible data, JSON |
| **Redis** | NoSQL (key-value) | Very fast cache, sessions |

> 💡 *In a previous project (Mistral gagnant), I used **PostgreSQL** to store a year of air-quality and weather data.*


## E. Relational vs non-relational databases

### Relational database (SQL)
Data is stored in **tables** (rows and columns) with a **fixed structure** defined in advance. Tables are **linked to each other** by identifiers — hence the word *relational*. They are queried with **SQL** and guarantee strong reliability (**ACID** properties, see section G).

> 🗂️ **Metaphor:** a well-organised set of spreadsheets, like an official form: every box has a name and an expected type, and sheets refer to each other by ID numbers.

```mermaid
erDiagram
    CUSTOMER ||--o{ ORDER : places
    CUSTOMER {
        int customer_id
        string name
        string email
    }
    ORDER {
        int order_id
        date order_date
        int customer_id
    }
```

### Non-relational database (NoSQL)
**NoSQL** means *"Not only SQL"*. Data is stored **without a fixed structure**: each record can have different fields. These databases are **flexible**, very **fast** and designed to handle **huge volumes** spread across many servers.

> 📦 **Metaphor:** storage boxes. Each box can hold different things: a "T-shirt" box has a size and a colour, a "laptop" box has RAM and a processor.

```json
{ "product_id": 1, "name": "T-shirt", "size": "M", "colour": "blue" }
{ "product_id": 2, "name": "Laptop", "ram_gb": 16, "cpu": "M3" }
```

There are 4 main NoSQL families:

| Family | Image | Tool | Use case |
|---|---|---|---|
| **Document** | JSON files | MongoDB | Product catalogue |
| **Key-value** | A cloakroom: a ticket gives a coat | Redis | Shopping cart, login sessions |
| **Column** | Very long columns of measurements | Cassandra | IoT sensors |
| **Graph** | A spider web of relationships | Neo4j | "Friends of friends" on social networks |

### Comparison

| | Relational (SQL) | Non-relational (NoSQL) |
|---|---|---|
| **Structure** | Fixed tables (schema) | Flexible, no fixed schema |
| **Language** | SQL | Depends on the tool |
| **Links between data** | Strong (foreign keys, joins) | Weak or none |
| **Reliability** | Very high (ACID) | Often favours speed over strict consistency |
| **Scaling** | Bigger server (vertical) | More servers (horizontal) |
| **Typical application** | Banking, accounting, bookings | Social networks, catalogues, real-time apps |
| **Examples** | PostgreSQL, MySQL, Oracle | MongoDB, Redis, Cassandra, Neo4j |

> ✅ **Rule of thumb:** if the data is well structured and must be 100 % reliable (money, bookings), choose **relational**. If the data changes shape often or comes in huge volumes, choose **NoSQL**.


## F. Primary key and foreign key

### Primary key (PK)
A column (or a group of columns) that **uniquely identifies each row** of a table. It must be **unique** and **never empty** (NOT NULL).

> 🪪 **Metaphor:** a national ID card number. Two people can share the same name, but never the same ID number.

### Foreign key (FK)
A column that **refers to the primary key of another table**. It creates the **link** between two tables. The DBMS checks that the referenced row really exists (**referential integrity**).

> 🔗 **Metaphor:** on an order form, instead of rewriting the customer's whole file, you just write down their **customer number**. The shop refuses the order if that customer number doesn't exist.

### Example

**Table `customer`**

| customer_id (PK) | name | email |
|---|---|---|
| 1 | Sarah Martin | sarah@mail.com |
| 2 | Karim Benali | karim@mail.com |

**Table `order`**

| order_id (PK) | order_date | customer_id (FK) |
|---|---|---|
| 101 | 2026-12-01 | 1 |
| 102 | 2026-12-03 | 1 |
| 103 | 2026-12-05 | 2 |

➡️ Orders 101 and 102 belong to Sarah (customer 1), order 103 belongs to Karim (customer 2).


❌ Inserting an order with `customer_id = 99` would be **refused**: customer 99 does not exist.

```mermaid
erDiagram
    CUSTOMER ||--o{ ORDER : places
    CUSTOMER {
        int customer_id PK
        string name
        string email
    }
    ORDER {
        int order_id PK
        date order_date
        int customer_id FK
    }
```

| | Primary key | Foreign key |
|---|---|---|
| **Role** | Identifies a row | Links to another table |
| **Unique?** | Yes, always | No (one customer, many orders) |
| **Can be empty?** | Never | Possible if the link is optional |
| **How many per table?** | Only one | Zero, one or several |


## G. ACID properties

A **transaction** is a group of operations that must be executed **together**. **ACID** is the set of 4 guarantees a relational DBMS gives so that transactions never leave the data in a broken state.

> 🏦 **Example used below:** Sarah sends **€100** to Karim. The transaction has 2 steps: ① remove €100 from Sarah's account, ② add €100 to Karim's account.

| Letter | Property | Promise | In the bank transfer |
|---|---|---|---|
| **A** | **Atomicity** | All or nothing | If the power goes off between ① and ②, **everything is cancelled**: Sarah never loses €100 that never arrived |
| **C** | **Consistency** | Rules are always respected | No forbidden negative balance; the total amount of money stays the same |
| **I** | **Isolation** | Transactions don't interfere | Two transfers at the same time don't get mixed up, like two customers at two different counters |
| **D** | **Durability** | Once confirmed, it's permanent | After "transfer completed", even a crash cannot erase it |

```mermaid
flowchart LR
    A[BEGIN] --> B[① Sarah −100 €]
    B --> C[② Karim +100 €]
    C -->|both steps OK| D[COMMIT ✅<br/>saved for good]
    B -->|error| E[ROLLBACK ↩️<br/>everything cancelled]
    C -->|error| E
```

In SQL, a transaction looks like this:

```sql
BEGIN;
UPDATE account SET balance = balance - 100 WHERE owner = 'Sarah';
UPDATE account SET balance = balance + 100 WHERE owner = 'Karim';
COMMIT;   -- or ROLLBACK; to cancel everything
```

> ⚛️ **Memory tip:** *atom* comes from the Greek *atomos*, "that cannot be cut". An atomic transaction cannot be cut in half.


## H. Merise and UML

Both are **modelling methods**: they draw the **plans** of an information system **before building it**.

> 🏠 **Metaphor:** you don't pour concrete before having a plan. Merise and UML are the architect's drawings of software.

### Merise
A **French** method (1980s), mainly used to **design databases**. It separates **data** from **processing** and works in **3 levels**:

| Level | House | Database |
|---|---|---|
| **MCD** – Conceptual Data Model | Architect's sketch | Entities and relationships, in plain language |
| **MLD** – Logical Data Model | Detailed plan | Tables with primary and foreign keys |
| **MPD** – Physical Data Model | Construction | SQL code (`CREATE TABLE`) |

**Use case: a library database**

**1. MCD** — *"A member borrows books; a book can be borrowed by several members over time."*

```mermaid
erDiagram
    MEMBER }o--o{ BOOK : borrows
    MEMBER {
        int member_id
        string name
    }
    BOOK {
        int book_id
        string title
    }
```

**2. MLD** — a *many-to-many* relationship becomes an **intermediate table** `LOAN` with **two foreign keys**:

```mermaid
erDiagram
    MEMBER ||--o{ LOAN : makes
    BOOK ||--o{ LOAN : "is borrowed in"
    MEMBER {
        int member_id PK
        string name
    }
    BOOK {
        int book_id PK
        string title
    }
    LOAN {
        int loan_id PK
        int member_id FK
        int book_id FK
        date loan_date
    }
```

**3. MPD** — the SQL code:

```sql
CREATE TABLE loan (
    loan_id   INT PRIMARY KEY,
    member_id INT REFERENCES member(member_id),
    book_id   INT REFERENCES book(book_id),
    loan_date DATE
);
```

### UML (Unified Modeling Language)
An **international**, standardised language to model a **whole application** (not only the database). It offers 14 diagrams; the most common are:

| Diagram | Question it answers |
|---|---|
| **Use case diagram** | *Who* can do *what* in the application? |
| **Class diagram** | What objects exist, what do they contain and what can they do? |
| **Sequence diagram** | *Who* talks to *whom*, and in *what order*? |

**Use case 1 – Class diagram** of the library app:

```mermaid
classDiagram
    class Member {
        +int member_id
        +string name
        +borrow(book)
        +give_back(book)
    }
    class Book {
        +int book_id
        +string title
        +is_available() bool
    }
    Member "1" --> "0..*" Book : borrows
```

**Use case 2 – Sequence diagram**: a member borrows a book on the website.

```mermaid
sequenceDiagram
    actor M as Member
    participant W as Website
    participant D as DBMS
    M->>W: Clicks "Borrow"
    W->>D: Is the book available?
    D-->>W: Yes
    W->>D: INSERT INTO loan ...
    D-->>W: Loan saved ✅
    W-->>M: "Enjoy your book!"
```

### Merise vs UML

| | Merise | UML |
|---|---|---|
| **Origin** | France, 1980s | International standard, 1997 |
| **Focus** | Databases (data first) | Whole application (objects) |
| **Main deliverables** | MCD → MLD → MPD | 14 diagrams (class, sequence, use case…) |
| **Typical use** | Designing the tables of a relational database | Designing an app before coding, sharing it with a team |


## I. The SQL language

**SQL** (*Structured Query Language*) is the standard language used to **talk to a relational DBMS**. It is **declarative**: you describe **what** you want, and the DBMS figures out **how** to get it. It reads almost like English.

> 🗣️ **Metaphor:** SQL is the language you speak to the librarian. `SELECT title FROM book WHERE author = 'Hugo';` means *"Bring me the titles of the books written by Hugo."*

### The 4 families of SQL commands

| Family | Role | Library image | Main commands |
|---|---|---|---|
| **DDL** – Data Definition Language | Define the structure | Build or remove the shelves | `CREATE`, `ALTER`, `DROP` |
| **DML** – Data Manipulation Language | Change the data | Add, edit or remove books | `INSERT`, `UPDATE`, `DELETE` |
| **DQL** – Data Query Language | Read the data | Search for books | `SELECT` |
| **DCL / TCL** – Control | Permissions and transactions | Give keys to staff, confirm operations | `GRANT`, `REVOKE`, `COMMIT`, `ROLLBACK` |

### Most used commands

```sql
-- DDL: create a table
CREATE TABLE book (
    book_id INT PRIMARY KEY,
    title   VARCHAR(100),
    author  VARCHAR(100),
    year    INT
);

-- DML: add, modify, delete rows
INSERT INTO book (book_id, title, author, year)
VALUES (1, 'Les Misérables', 'Victor Hugo', 1862);

UPDATE book SET year = 1863 WHERE book_id = 1;

DELETE FROM book WHERE book_id = 1;

-- DQL: read data
SELECT title, year
FROM book
WHERE author = 'Victor Hugo'
ORDER BY year DESC;
```

### Anatomy of a SELECT query (keywords always in this order)

| Keyword | Question | Example |
|---|---|---|
| `SELECT` | Which columns? | `SELECT name, population` |
| `FROM` | Which table? | `FROM world` |
| `WHERE` | Which rows? (filter) | `WHERE continent = 'Europe'` |
| `GROUP BY` | Group by what? | `GROUP BY continent` |
| `HAVING` | Which groups? (filter after grouping) | `HAVING SUM(population) > 100000000` |
| `ORDER BY` | In what order? | `ORDER BY population DESC` |
| `LIMIT` | How many rows? | `LIMIT 10` |

**Useful functions and operators:** `COUNT()`, `SUM()`, `AVG()`, `MIN()`, `MAX()`, `LIKE` (text pattern), `IN` (list of values), `BETWEEN` (range), `AND` / `OR`.


### Joins

A **join** combines two tables into one result, using a column they **share** — usually a **foreign key** matching a **primary key** (see section F).

> 💒 **Metaphor:** a wedding seating plan. Employees are the **guests**, departments are the **tables**. Each join answers a different question about who sits where.

**Example data**

| employee_id | name | department_id |
|---|---|---|
| 1 | Alice | 1 |
| 2 | Bob | 2 |
| 3 | Chloé | NULL *(no department yet)* |

| department_id | department_name |
|---|---|
| 1 | IT |
| 2 | HR |
| 3 | Marketing *(no employee yet)* |

**The query (only the join type changes):**

```sql
SELECT e.name, d.department_name
FROM employee AS e
INNER JOIN department AS d          -- or LEFT / RIGHT / FULL JOIN
    ON e.department_id = d.department_id;
```

### The 4 main joins at a glance

![SQL joins shown as Venn diagrams](images/sql_joins.svg)

*Coloured area = rows kept in the result. Grey names = rows left out.*

| Join | Keeps… | Result |
|---|---|---|
| **INNER JOIN** | Only rows that match on both sides | Alice–IT, Bob–HR |
| **LEFT JOIN** | All rows of the **left** table + their matches | Alice–IT, Bob–HR, Chloé–NULL |
| **RIGHT JOIN** | All rows of the **right** table + their matches | Alice–IT, Bob–HR, NULL–Marketing |
| **FULL OUTER JOIN** | All rows of both tables | Alice–IT, Bob–HR, Chloé–NULL, NULL–Marketing |
| **CROSS JOIN** | Every possible combination, no matching | 3 × 3 = 9 rows |

### Who keeps the list?

In each join, one table is the **"boss list"**: nobody on it is removed. A row with no partner is **kept**, and the missing side is filled with **NULL** (an empty box). **NULL does not mean "removed"**.

| Join | Boss list (nobody removed) | Rows without a partner… |
|---|---|---|
| **INNER** | none | are removed from both sides |
| **LEFT** | left table (`employee`) | stay, with NULL next to them |
| **RIGHT** | right table (`department`) | stay, with NULL next to them |
| **FULL** | both tables | stay on both sides |

> 🛎️ **LEFT JOIN = the receptionist.** She reads the **guest list** line by line and writes each guest's table, or "no table" (NULL). Chloé is on her list, so she stays. The empty Marketing table is never on her list, so it never appears.
>
> 🍽️ **RIGHT JOIN = the waiter.** He walks from **table to table** and writes who is seated, or "empty" (NULL). Marketing is on his list, so it stays. Chloé is seated nowhere, so he never meets her.

### CROSS JOIN: every combination

No matching at all: each row of the left table is paired with each row of the right table, like a restaurant with 3 starters and 3 main courses giving **9 possible menus**.

| | IT | HR | Marketing |
|---|---|---|---|
| **Alice** | Alice–IT | Alice–HR | Alice–Marketing |
| **Bob** | Bob–IT | Bob–HR | Bob–Marketing |
| **Chloé** | Chloé–IT | Chloé–HR | Chloé–Marketing |

> 💡 *The **left** table is the one written **before** `JOIN`, the **right** table the one written **after**. A RIGHT JOIN is a LEFT JOIN seen in a mirror: in practice, most people use LEFT JOIN and put the "boss" table first.*
>
> ⚠️ *MySQL does not support `FULL OUTER JOIN` directly: it is rebuilt with `LEFT JOIN … UNION … RIGHT JOIN`.*


---

# Glossary

*Simple definitions for readers with no computer science background.*

| Term | Simple definition | Everyday comparison |
|---|---|---|
| **Accuracy** | Data is correct and true | A phone number that really reaches the right person |
| **ACID** | 4 guarantees that keep transactions safe: Atomicity, Consistency, Isolation, Durability | A bank transfer that never goes wrong |
| **Alias** | A short nickname given to a table or column in a query (`AS e`) | Calling "Elisabeth" "Lisa" |
| **Backup** | A safety copy of the data | Photocopying important papers |
| **BI (Business Intelligence)** | Tools that turn data into reports and dashboards for decisions | A car dashboard showing speed and fuel |
| **Cardinality** | How many items can be linked on each side of a relationship (one, many…) | One mother can have several children |
| **Class (UML)** | The model of an object: what it contains and what it can do | A cake recipe, used to make many cakes |
| **Column** | A vertical part of a table, holding one kind of information | The "phone number" column of a contact list |
| **COMMIT** | Confirms a transaction for good | Clicking "Confirm payment" |
| **Concurrency** | Many users working on the same data at the same time | Several customers served at different counters |
| **Data** | A raw element (number, word, date, image…) | An ingredient |
| **Data cleaning** | Fixing errors, filling gaps and removing duplicates | Sorting and washing vegetables before cooking |
| **Data Lake** | Cheap storage for all kinds of raw data | A lake fed by many rivers |
| **Data swamp** | A Data Lake so messy that nobody can find anything | A lake turned into a muddy swamp |
| **Data Warehouse** | Storage for cleaned, structured data ready for analysis | Bottled water on supermarket shelves |
| **Database** | An organised collection of data | A library |
| **DBMS** | Software that stores, finds, protects and backs up the data | The librarian |
| **DDL / DML / DQL** | SQL command families: define structure / change data / read data | Build shelves / add books / search books |
| **Declarative** | You say *what* you want, not *how* to get it | Ordering a dish without explaining the recipe |
| **Duplicate** | The same record saved twice | A contact saved twice in your phone |
| **Entity** | A "thing" we store information about (customer, book…) | A character in a story |
| **ETL** | Extract, Transform, Load: collecting, cleaning and storing data | Picking, washing and storing vegetables |
| **Foreign key (FK)** | A column that points to the primary key of another table | Writing a friend's ID number on your form |
| **Information** | Data that has been processed and put in context | The cake made from the ingredients |
| **Join** | Combining two tables into one result through a shared column | A wedding seating plan matching guests and tables |
| **JSON** | A text format storing data as labelled fields `{"name": "Sarah"}` | A form with labelled boxes |
| **Lakehouse** | Combines the cheap storage of a lake with the order of a warehouse | A bottling plant built on the shore of a lake |
| **Loan** | A borrowing record (who took which book, when) | The librarian's notebook of borrowed books |
| **Many-to-many** | Each item on one side can be linked to many on the other, and vice versa | Students and classes: each student has many classes, each class many students |
| **MCD / MLD / MPD** | Merise's 3 levels: conceptual, logical, physical model | Sketch → detailed plan → building the house |
| **NoSQL** | Databases without a fixed structure ("Not only SQL") | Storage boxes with different contents |
| **NOT NULL** | A rule saying a box can never be left empty | A mandatory field on a form |
| **NULL** | No value at all (not 0, not empty text) | An empty box on a form |
| **Primary key (PK)** | A column that uniquely identifies each row | A national ID card number |
| **Query** | A question asked to the database | Asking the librarian for a book |
| **Referential integrity** | The DBMS refuses a link to something that doesn't exist | A shop refusing an order for an unknown customer |
| **ROLLBACK** | Cancels a transaction and goes back to the start | Clicking "Cancel" before paying |
| **Row** | A horizontal line of a table: one record | One contact in your contact list |
| **Scaling** | Growing to handle more data: bigger server (vertical) or more servers (horizontal) | A bigger truck vs. more trucks |
| **Schema** | The structure of a table: its columns and their types | The layout of an official form |
| **Schema-on-read** | Data is organised only when it is read | Throwing clothes in a bag, sorting when needed |
| **Schema-on-write** | Data is organised before it is stored | Folding clothes before putting them away |
| **SQL** | The language used to talk to a relational database | The language you speak to the librarian |
| **Structured / unstructured data** | Data in neat tables vs. data in free form (photos, videos…) | A labelled chest of drawers vs. clothes piled on the bed |
| **Table** | A grid of rows and columns storing one kind of thing | A spreadsheet |
| **Transaction** | A group of operations done together, all or nothing | A bank transfer: money leaves one account and arrives in another |
| **UML** | An international drawing language to plan software | Architects' symbols understood worldwide |
| **VARCHAR** | A text column with a maximum length | A form box limited to 100 characters |