# Olist E-Commerce Data Engineering Pipeline

End-to-end data engineering pipeline ingesting the **Olist Brazilian E-Commerce dataset** from Kaggle into **Databricks Unity Catalog Volumes**, with downstream **Medallion architecture (Bronze / Silver / Gold)** transformations powered by **dbt Core**.

---

## Architecture Overview

```text
Kaggle API (Olist CSVs)
        │
        ▼
Python Ingestion Script (scripts/upload_raw_to_volume.py)
        │
        ▼
Databricks Unity Catalog Managed Volume
(/Volumes/workspace/olist_raw/landing_files/)
        │
        ▼
dbt Core Transformations (Bronze → Silver → Gold)
```

---

## Project Structure

```text
olist-databricks-data-engineering/
├── scripts/
│   └── upload_raw_to_volume.py   # Downloads Olist CSVs from Kaggle & uploads to Databricks Volume
├── .env                          # Local secrets (excluded from Git)
├── .gitignore                    # Ignores .env, raw data/, .venv/
├── requirements.txt              # Python dependencies
└── README.md
```

---

## Prerequisites

- **Python 3.10+**
- **Kaggle Account** with API token (`KAGGLE_API_TOKEN` in `KGAT_` format)
- **Databricks Workspace** with Unity Catalog enabled and a target Managed Volume created:
  - `/Volumes/workspace/olist_raw/landing_files/`

---

## Setup & Usage

### 1. Clone the repository
```bash
git clone https://github.com/bahaalashin-data/olist-databricks-data-engineering.git
cd olist-databricks-data-engineering
```

### 2. Create a virtual environment & install dependencies
```bash
python -m venv .venv
# Windows (PowerShell)
.venv\Scripts\Activate.ps1
# macOS / Linux
source .venv/bin/activate

pip install -r requirements.txt
```

### 3. Configure environment variables
Create a `.env` file in the project root:
```env
KAGGLE_API_TOKEN=your_kaggle_api_token_here
DATABRICKS_HOST=https://your-workspace.cloud.databricks.com
DATABRICKS_TOKEN=your_databricks_pat_here
```

### 4. Run raw ingestion
```bash
python scripts/upload_raw_to_volume.py
```
This script downloads the 9 Olist CSV files and uploads them to `/Volumes/workspace/olist_raw/landing_files/`.

---

## Roadmap

- [x] Ingest 9 Olist raw CSV files into Databricks Managed Volume
- [x] Configure `.gitignore` and version control on GitHub
- [ ] Create Bronze tables from landing CSV files in Databricks
- [ ] Initialize and configure `dbt Core` project for Silver & Gold transformations
- [ ] Add data quality tests and documentation in dbt