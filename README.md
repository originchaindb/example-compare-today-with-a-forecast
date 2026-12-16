# Compare today with a forecast

**Solar power** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3003) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#compare-today-with-a-forecast)

**Which array produced less than planned?** A solar team wants to review panels that produced less energy than expected. A single total might hide a shortfall on one building.

Draw two bars for each roof. A gap matters here only when the measured bar is shorter than its forecast.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-compare-today-with-a-forecast.git
cd example-compare-today-with-a-forecast
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | actual | forecast |
| --- | --- | --- |
| Roof | 48 | 45 |
| Shed | 18 | 22 |
| Deck | 12 | 12 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.panels` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, actual, forecast
FROM unishop.panels
ORDER BY id;
```

Read the energy figures in the same unit. Roof beat its forecast and Deck matched it exactly.

### 2. Answer the question

```sql
SELECT id, forecast - actual AS gap
FROM unishop.panels
WHERE actual < forecast;
```

Keep the shortfalls and subtract the measured amount from the forecast. Shed is short by four units.

```json
[
  {
    "id": "Shed",
    "gap": 4
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

A gap tells you where to look. Check cloud cover and readings before guessing why it happened.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
