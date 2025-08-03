import os
from dotenv_vault import load_dotenv

# Load .env (or pull from Dotenv Vault if configured)
load_dotenv()

# Get secret
secret = os.getenv("SUPER_SECRET")

# Print the secret
print(f"Secret says: {secret}")
