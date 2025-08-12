# TPC-H Benchmark for MariaDB ColumnStore

- This toolset is based on v3.0.1 downloaded from the official TPC website:
https://www.tpc.org/.
- Note: The below instructions assume that the MariaDB ColumnStore system
is up and running.
- TPC-H queries are numbered from 1 to 22.
- There are 5 query variants: 8, 12, 13, 14, 15.

### Build the TPC-H binaries
```bash
cd dbgen
make
```

### Generate the load data for the tables
In the below, we are generating the 100GB dataset (this is called as the scale
factor SF). For SF=100GB, it takes approximately 1 hour to generate the dataset
for all 8 TPC-H tables.

Following values for SF are allowed for TPC-H:
1GB, 10GB, 100GB, 300GB, 1000GB, 3000GB, 10000GB, 30000GB, 100000GB
```bash
cd dbgen
./dbgen -s 100 -v
```

### Create the datawarehouse tables in the database
```bash
cd dbgen
mariadb < dss.ddl
```

### Load data into the warehouse tables
```bash
cd dbgen
cpimport tpc_h supplier ./supplier.tbl
cpimport tpc_h region ./region.tbl
cpimport tpc_h part ./part.tbl
cpimport tpc_h partsupp ./partsupp.tbl
cpimport tpc_h orders ./orders.tbl
cpimport tpc_h nation ./nation.tbl
cpimport tpc_h customer ./customer.tbl
cpimport tpc_h lineitem ./lineitem.tbl
```

### Generate executable queries from query templates
Please note that this step is optional as the executable queries
are already uploaded in this project.
```bash
cd dbgen/queries
./gen_queries.sh
```
The above step creates a directory `dbgen/eqt` with .sql query files.

### Test run a TPC-H query
```
cd dbgen
mariadb tpc_h < eqt/1.sql
```
