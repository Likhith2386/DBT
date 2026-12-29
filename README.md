# dbt Snowflake Project

A practice project using dbt with Snowflake. The dbt code is in `project_snowflake/`.

## Prerequisites

- Python (a version supported by dbt)
- Git
- A Snowflake account with a warehouse, database and schema you can use

The commands below are for Windows PowerShell.

## 1. Clone the repository

```powershell
git clone https://github.com/Likhith2386/DBT.git
cd DBT
```

## 2. Create and activate a virtual environment

```powershell
python -m venv project
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
.\project\Scripts\Activate.ps1
```

On macOS or Linux, use `source project/bin/activate` instead.

## 3. Install the packages

```powershell
pip install -r requirements.txt
```

## 4. Set up your Snowflake connection

Create the file `C:\Users\<your-username>\.dbt\profiles.yml` (create the `.dbt` folder if needed):

```yaml
your_profile_name:          # must match "profile:" in project_snowflake/dbt_project.yml
  target: dev
  outputs:
    dev:
      type: snowflake
      account: your_account_identifier
      user: your_username
      password: your_password
      role: your_role
      warehouse: your_warehouse
      database: your_database
      schema: your_schema
      threads: 4
```

If your account requires multi-factor authentication, see the dbt Snowflake setup docs for other sign-in methods.

**Never commit `profiles.yml` or your password to Git.**

## 5. Run the project

```powershell
cd project_snowflake
dbt debug    # test the connection
dbt deps     # install dbt packages, if any
dbt seed     # load CSV files from seeds/
dbt run      # build the models
dbt test     # run the tests
```

Some models may read from tables that already exist in Snowflake. If `dbt run` reports a missing object, create that table or point the source to your own.
