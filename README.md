# 🏬 E-Commerce Database Model

This repository contains a complete database model for an online store system, created as part of the **Database Systems** course at university of Novi Sad.  
The model was designed and implemented using **Oracle SQL Data Modeler**, starting from a logical ER model, transforming it into a relational schema, and finally generating executable DDL scripts.

---

## 📌 Project Overview

The goal of this database system is to support the operations of a small to medium-sized **online shop**, providing centralized and reliable storage for:

- User accounts and roles (customers & administrators)
- Product catalog and categorization
- Inventory management (individual physical items / articles)
- Pricing through time (product price lists)
- Orders and order line items
- Payment records (including payment method specialization)
- Shipments, delivery tracking and couriers
- Customer reviews
- Discounts
- Refund requests and processing

The database enforces **data consistency**, **referential integrity**, and prevents redundancy through normalization and properly defined constraints.

---

## 🧩 Key Concepts & Entities

### Users and Roles

- `Korisnik` is the base entity identified by **email**.
- Specializations:
  - `Kupac` (Customer)
  - `Administrator` (Admin with employment details)

### Product Model

- `Proizvod` stores product-level data (name, dimensions, weight, color, description).
- Each product belongs to a `Kategorija`, supporting **hierarchical categories**.
- Each product has one associated `Garancija` defining warranty terms.

### Inventory & Pricing

- `Artikal` represents a **physical item** of a product, identified by a **serial number**.
- `Cenovnik Proizvoda` defines the price of a product during a specific time range, ensuring **non-overlapping validity periods**.

### Orders & Sales

- `Porudzbina` represents a customer order.
- `Stavka Porudzbine` is a weak entity containing individual purchased items.
- `Placanje` is linked **1-to-1** with an order, representing the payment record.

### Delivery & Shipping

- `Dostava` tracks shipment status for an order.
- `Kurirska Sluzba` represents a courier company.
- `Cenovnik Dostave` defines delivery pricing depending on destination and package weight.

### Feedback & After-Purchase Actions

- `Recenzija` allows customers to leave reviews **only for products they purchased**.
- `Popust` can be applied to orders.
- `Refundacija` handles customer refund or replacement requests.

---

## 🧱 Entity-Relationship Diagram (Logical Model)

![Logical ER Diagram](docs/logical.png)

---

## 🗄️ Relational Schema Diagram

![Relational Schema](docs/relational.png)

---

## 🗃️ Database Scripts

| File                   | Description                                                       |
| ---------------------- | ----------------------------------------------------------------- |
| `bp.ddl`               | Generated DDL for table creation, keys, and constraints           |
| `test_data_insert.sql` | Sample seed data for testing                                      |
| `bp.dmd`               | Oracle SQL Data Modeler project descriptor                        |
| `/bp/`                 | Model source definition (XML files — **keep in version control**) |

---

## 🧭 How to Use

### 1. Create Schema in Oracle

```sql
@bp.ddl
```

### 2. Populate Sample Data

```sql
@test_data_insert.sql
```

### 3. Open Model in Oracle SQL Data Modeler

```
File → Data Modeler → Open → select bp.dmd
```

---

## 🗂️ Recommended Folder Structure

```
.
├── model/
│   ├── bp.dmd
│   └── bp/
├── sql/
│   ├── bp.ddl
│   └── test_data_insert.sql
├── docs/
│   ├── Logical.pdf
│   ├── Relational.pdf
│   └── Specifikacija.doc
└── README.md
```

---

## 📜 License

This project is developed for **academic and learning purposes**.  
Reuse is allowed with credit.
