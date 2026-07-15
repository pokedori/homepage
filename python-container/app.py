import os

from dotenv import load_dotenv


load_dotenv()

app_name = os.getenv("APP_NAME", "test-python")
app_env = os.getenv("APP_ENV", "development")

print(f"{app_name} is ready! environment={app_env}")
