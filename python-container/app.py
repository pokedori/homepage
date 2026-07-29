#
# develop
# 初期の起動として確認用のapp.py、Djangoでは利用しないなー
#

import os
from pathlib import Path

from dotenv import load_dotenv

load_dotenv(Path(__file__).with_name(".env"))

app_name = os.getenv("APP_NAME", "test-python")
app_env = os.getenv("APP_ENV", "development")

print(f"{app_name} is ready! environment={app_env}")
