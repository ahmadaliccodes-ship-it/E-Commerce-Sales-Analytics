<p align="center">
  <img src="assets/banner.svg" alt="E-Commerce Sales Analytics banner" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.14-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python">
  <img src="https://img.shields.io/badge/uv-package%20manager-DE5FE9?style=flat-square&logo=uv&logoColor=white" alt="uv">
  <img src="https://img.shields.io/badge/Pandas-ETL-150458?style=flat-square&logo=pandas&logoColor=white" alt="Pandas">
  <img src="https://img.shields.io/badge/PostgreSQL-Data%20Warehouse-4169E1?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL">
  <img src="https://img.shields.io/badge/SQLAlchemy-ORM-D71F00?style=flat-square&logo=sqlalchemy&logoColor=white" alt="SQLAlchemy">
  <img src="https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=flat-square&logo=powerbi&logoColor=black" alt="Power BI">
</p>

---

## <img src="assets/icons/about.svg" width="28" height="28" align="absmiddle" alt="About"> About

An end-to-end analytics project built on a messy e-commerce orders dataset. Raw order records are loaded from Excel, cleaned and enriched with **Python & Pandas**, stored in **PostgreSQL**, explored with **SQL** in pgAdmin, and presented in an interactive **Power BI** dashboard.

**What the project answers**

- How much revenue and profit are we generating, and from which products, categories and cities?
- How do sales trend month over month?
- Which payment methods do customers prefer?
- How many orders are delivered, pending, returned or cancelled?

**Dataset snapshot:** 524 raw rows → **380 clean rows × 21 columns** (15 original + 6 engineered).

---

## <img src="assets/icons/pipeline.svg" width="28" height="28" align="absmiddle" alt="Pipeline"> Project Pipeline

```mermaid
flowchart LR
    A["Excel Raw Data<br/>(.xlsx)"] --> B["Python & Pandas<br/>ETL & Feature Engineering"]
    B --> C["PostgreSQL<br/>Data Warehouse"]
    C --> D["pgAdmin<br/>SQL Analysis"]
    D --> E["Power BI<br/>Executive Dashboard"]
```

| Stage | Tool | What happens |
|-------|------|--------------|
| 1. Extract | Excel / Pandas | Load `Ecommerce_Unclean_Project.xlsx` from `data/raw/` |
| 2. Transform | Pandas | Clean, validate and engineer features (see below) |
| 3. Load | SQLAlchemy + psycopg2 | Write the cleaned table `ecommerce_cleaned` to PostgreSQL |
| 4. Analyse | pgAdmin / SQL | Run KPI and trend queries from `sql/business_insights.sql` |
| 5. Visualise | Power BI | Interactive dashboard in `Ecommerce_Cleaned.pbix` |

### Data cleaning & feature engineering

| Step | Treatment |
|------|-----------|
| Duplicates | Removed exact duplicate rows (11 found) |
| Placeholder nulls | `N/a`, `NULL` and blank strings converted to `NaN` |
| Text formatting | Whitespace stripped; names, cities and states title-cased |
| Invalid emails | Rows without a valid `@` removed |
| Dates | `Order_Date` and `Delivery_Date` converted to `datetime` |
| Numeric columns | `Qty`, `Unit_Price`, `Discount` coerced to numbers |
| Invalid quantity | Rows with `Qty` ≤ 0 removed |
| Missing values | `Discount` → 0, `Phone` → `Unknown`, `Delivery_Date` → `Order_Date` |
| **Engineered columns** | `Sales`, `Net_Amount`, `Profit`, `Month`, `Year`, `Weekday` |

```text
Sales       = Qty × Unit_Price
Net_Amount  = Sales − (Sales × Discount / 100)
Profit      = Net_Amount × 0.02      # assumed 2% margin
```

---

## <img src="assets/icons/dashboard.svg" width="28" height="28" align="absmiddle" alt="Dashboard"> Dashboard

<p align="center">
  <img src="dashboard_images/PowerBI%20dashboard%20image.jpeg" alt="E-Commerce Sales Analysis Power BI dashboard" width="100%">
</p>

The dashboard includes:

- **KPI cards:** Total Sales, Total Profit, Total Orders, Average Order Value
- **Trends:** Sales by month
- **Breakdowns:** Sales by product, category, city, payment mode and order status
- **Slicers:** Month, City and Payment Mode for interactive filtering

> The screenshot shows the dashboard with the **Jaipur** city filter applied.

---

## <img src="assets/icons/folder.svg" width="28" height="28" align="absmiddle" alt="Folder structure"> Folder Structure

```text
ecommerce-cleaning-project/
├── assets/
│   ├── banner.svg                    # README banner
│   └── icons/                        # Section heading icons
├── dashboard_images/
│   └── PowerBI dashboard image.jpeg  # Dashboard screenshot
├── data/
│   ├── raw/                          # Ecommerce_Unclean_Project.xlsx
│   └── processed/                    # Ecommerce_Cleaned.csv
├── notebook/
│   └── Ecommerce_Cleaned.ipynb       # ETL: cleaning, features, PostgreSQL load
├── sql/
│   └── business_insights.sql         # KPI & analysis queries
├── .env                              # Local DB credentials (not committed)
├── .env.example                      # Template for DB credentials
├── .gitignore
├── .python-version                   # Python version pinned for uv
├── pyproject.toml                    # Project metadata & dependencies
├── requriements.txt                  # Dependency list (pip-style reference)
├── uv.lock                           # Locked dependency versions
└── README.md
```

---

## <img src="assets/icons/run.svg" width="28" height="28" align="absmiddle" alt="How to run"> How to Run

This project was created with `uv init --no-package` and is run entirely with [uv](https://docs.astral.sh/uv/).

### Prerequisites

- [uv](https://docs.astral.sh/uv/getting-started/installation/) installed
- [PostgreSQL](https://www.postgresql.org/download/) running locally (with pgAdmin)
- [Power BI Desktop](https://powerbi.microsoft.com/desktop/) to open the `.pbix` file

### Steps

**1. Clone the repository**

```bash
git clone <your-repo-url>
cd ecommerce-cleaning-project
```

**2. Install dependencies** (uv creates `.venv` and installs the exact versions from `uv.lock`)

```bash
uv sync
```

**3. Configure the database connection**

```bash
cp .env.example .env        # Windows: copy .env.example .env
```

Edit `.env` with your PostgreSQL details:

```env
DB_USER=your_username
DB_PASSWORD=your_password
DB_HOST=localhost
DB_PORT=5432
DB_NAME=Ecommerce_Cleaned
```

**4. Create the database** in pgAdmin (or `psql`) with the same name as `DB_NAME`:

```sql
CREATE DATABASE "Ecommerce_Cleaned";
```

**5. Add the raw data** — place `Ecommerce_Unclean_Project.xlsx` in `data/raw/`.

**6. Run the ETL notebook with uv**

```bash
uv run --with jupyter jupyter lab
```

Open `notebook/Ecommerce_Cleaned.ipynb` and run all cells. The notebook cleans the data, saves `data/processed/Ecommerce_Cleaned.csv`, and loads it into the `ecommerce_cleaned` table in PostgreSQL.

> **Tip:** a `Connection refused` error means the PostgreSQL server isn't running or the `.env` host/port is wrong.

**7. Run the SQL analysis** — open `sql/business_insights.sql` in pgAdmin's Query Tool and run the queries.

**8. Explore the dashboard** — open `Ecommerce_Cleaned.pbix` in Power BI Desktop and refresh the data source if needed.

---

## <img src="assets/icons/sql.svg" width="28" height="28" align="absmiddle" alt="SQL insights"> SQL Insights

`sql/business_insights.sql` contains 9 queries grouped by theme:

| Theme | Questions answered |
|-------|--------------------|
| Data verification | Preview ingested records |
| Executive KPIs | Total orders, total net sales |
| Product performance | Products ranked by sales and by profit |
| Geographic & monthly trends | Top cities, monthly sales distribution |
| Payments & fulfilment | Payment-mode preference, audit of cancelled orders |

---

## <img src="assets/icons/stack.svg" width="28" height="28" align="absmiddle" alt="Tech stack"> Tech Stack

| Layer | Technology |
|-------|-----------|
| Language | Python 3.14 |
| Environment & packaging | uv |
| Data processing | Pandas, NumPy, openpyxl |
| Database | PostgreSQL, SQLAlchemy, psycopg2 |
| Config | python-dotenv |
| SQL client | pgAdmin |
| Visualisation | Power BI |

---

## <img src="assets/icons/author.svg" width="28" height="28" align="absmiddle" alt="Author"> Author

**Ahmad Ali**