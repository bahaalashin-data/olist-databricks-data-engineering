#Raw Ingestion
import os
from pathlib import Path

from databricks.sdk import WorkspaceClient
from dotenv import load_dotenv
from kaggle.api.kaggle_api_extended import KaggleApi

load_dotenv()

DATASET_SLUG = "olistbr/brazilian-ecommerce"
LOCAL_RAW_DIR = Path("data/raw_kaggle")
VOLUME_DIR = "/Volumes/workspace/olist_raw/landing_files"


def download_from_kaggle(target_dir: Path) -> None:
    target_dir.mkdir(parents=True, exist_ok=True)
    api = KaggleApi()
    api.authenticate()
    print(f"Downloading {DATASET_SLUG} -> {target_dir}...")
    api.dataset_download_files(DATASET_SLUG, path=str(target_dir), unzip=True)
    print("Kaggle download & unzip complete.")


def upload_csvs_to_volume(local_dir: Path, volume_dir: str) -> None:
    host = os.environ["DATABRICKS_SERVER_HOSTNAME"].strip()
    token = os.environ["DATABRICKS_TOKEN"].strip()

    host_url = host if host.startswith("http") else f"https://{host}"
    client = WorkspaceClient(host=host_url, token=token)

    csv_files = sorted(local_dir.rglob("*.csv"))
    if not csv_files:
        raise FileNotFoundError(f"No CSV files found in {local_dir}")

    for csv_path in csv_files:
        remote_path = f"{volume_dir.rstrip('/')}/{csv_path.name}"
        print(f"Uploading {csv_path.name} -> {remote_path}")
        with csv_path.open("rb") as f:
            client.files.upload(remote_path, f, overwrite=True)

    print(f"Done. Uploaded {len(csv_files)} raw CSV files.")


if __name__ == "__main__":
    download_from_kaggle(LOCAL_RAW_DIR)
    upload_csvs_to_volume(LOCAL_RAW_DIR, VOLUME_DIR)