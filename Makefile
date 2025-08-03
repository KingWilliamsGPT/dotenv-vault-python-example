install:
	pip install -r requirements.txt


runapp:
	python main.py


env-new:
	@read -p "Enter your Vault ID (starts with vlt_): " VAULT_ID; \
	npx dotenv-vault@latest new $$VAULT_ID


env-new-py:
	python .scripts/.env-new.py


env-login:
	npx dotenv-vault@latest login


env-open:
	npx dotenv-vault@latest open


env-pull:
	npx dotenv-vault@latest pull


env-push:
	npx dotenv-vault@latest push