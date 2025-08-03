# dotenv-vault-python-example
A simple Python project that securely loads secrets using dotenv-vaut


### Setup
```bash
$ python -m venv env
$ source env/bin/activate # Or env/Scripts/activate for Windows
$ make install # Or pip install -r requirements.txt

# should install successfully installed cffi-1.17.1 cryptography-45.0.5 pycparser-2.22 python-dotenv-1.1.1 python-dotenv-vault-0.7.0
```

### Optional
```
$ cp .env.example .env # for linux/powershell/max Or copy .env.example .env (CMD)
```

Put someting in the `.env` file.

```ini
SUPER_SECRET="I secretely love K-Pop music"
```


# Create an account with Dotenv Vault 

- Go to https://vault.dotenv.org/
- Create a project
- Add secret keys like as seen in the image below
![setenvonline](.git-assets/setenvonline.png)

- Copy the Vault ID something like `(vlt_85...c0)` and use it like this


```bash
$ npx dotenv-vault@latest new vlt_85...cc0  # make env-new

5d...cc0
Need to install the following packages:
dotenv-vault@1.27.0
Ok to proceed? (y) y

npm warn deprecated lodash.template@4.5.0: This package is deprecated. Use https://socket.dev/npm/package/eta instead.
npm warn deprecated @oclif/screen@3.0.8: Package no longer supported. Contact Support at https://www.npmjs.com/support for more info.
local:    Adding .env.vault (DOTENV_VAULT)... done
local:    Added to .env.vault (DOTENV_VAULT=vlt_851f0...)

Next run npx dotenv-vault@latest push

```

- Now you can login with this command or just pull `make env-pull` which would automaticaly ask you to login

```bash
$ npx dotenv-vault@latest login  # make env-login

local:    Login URL: https://vault.dotenv.org/login?DOTENV_VAULT=vlt_85...&requestUid=req_7...
local:    Press y (or any key) to open up the browser to login and generate credential (.env.me) or q to exit: y
local:    Opening browser to https://vault.dotenv.org/login?DOTENV_VAULT=vlt_85...&requestUid=req_71...
local:    Waiting for login and credential (.env.me) to be generated... done
local:    Created .env.me (DOTENV_ME=me_b86642...)
```

- Now you can open your project in the browser like this

```bash
$ npx dotenv-vault@latest open  # make env-open

local:    Project URL: https://vault.dotenv.org/open?DOTENV_VAULT=vlt_85...&environment=undefined
local:    Press y (or any key) to open up the browser to view your project or q to exit:
local:    Press y (or any key) to open up the browser to view your project or q to exit: y
local:    Opening project page... done
local:    Opening browser to https://vault.dotenv.org/open?DOTENV_VAULT=vlt_85...&environment=undefined
```