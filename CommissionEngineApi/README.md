# TC Direct Commission Engine

## Overview

This project is a sample ASP.NET Core Web API solution created for the TC Direct technical assessment.

The solution includes:

- Commission calculation API
- Distributor hierarchy structure
- SQL sample data generation scripts
- Code review document in markdown format

---

## Technologies Used

- ASP.NET Core Web API
- Entity Framework Core
- SQL Server
- C#
- Dependency Injection
- Async/Await Programming

---

## Project Structure

```
CommissionEngineApi/
│
├── Controllers/
├── Data/
├── DTOs/
├── Models/
├── Services/
│
├── SQL/
│   ├── Database Create and Data Insert.sql
│   └── TASK 1A - SQL QUERY.sql
│
├── DOCS/
│   └── Code_Review_CSV_Export.md
│
├── appsettings.json
├── Program.cs
└── README.md
```

---

## Database Setup

### 1. Open SQL Server Management Studio

Run the SQL script located in:

```
SQL/TCDirectCommissionEngine Database Create and Data Insert.sql
```

This script will:

- Create the database
- Create all required tables
- Insert sample distributor and sales data

---

### 2. Run the Aggregation Query

Run the SQL script located in:

```
SQL/TASK 1A - SQL QUERY.sql
```

This script will:

- Aggregate distributor sales data
- Return self, direct downline, and second-level downline totals
- Support commission calculations

---

## Running the API

### 1. Restore Packages

```
dotnet restore
```

---

### 2. Update the Connection String

Update the connection string inside:

```
appsettings.json
```

Example:

```json
"ConnectionStrings": {
  "DefaultConnection":
    "Server=.;Database=TCDirectCommissionEngine;Trusted_Connection=True;TrustServerCertificate=True;"
}
```

---

### 3. Run the Application
dotnet run
---

## API Endpoints

### Calculate Commission

#### Request

```http
GET /api/commission/{distributorId}?startDate=2026-05-01&endDate=2026-05-31
```

---

#### Example

```http
GET /api/commission/1?startDate=2026-05-01&endDate=2026-05-31
```

---

#### Response

```json
{
  "distributorId": 1,
  "startDate": "2026-05-01T00:00:00",
  "endDate": "2026-05-31T00:00:00",
  "commission": 1250.00
}
```

---

#### Business Rules

- Level 0 (Self): 5% commission on own sales
- Level 1 (Direct Downline): 3% commission on direct downline sales
- Level 2 (Second-Level Downline): 1% commission on second-level downline sales

---



## Code Review

The code review document can be found in:

```text
DOCS/Code_Review_CSV_Export.md
```

---
