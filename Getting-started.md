# Getting started with ToroDB

This guide provides information for getting started with ToroDB. The guide covers various flavours of Linux distribution.

## Requisites

ToroDB is a Java application and requires Java Virtual Machine 7 or 8 to run (we suggest using Oracle JRE 8). To check installed Java Virtual Machine use following command:

```sh
java -version
```

### MongoDB

At the moment ToroDB only support MongoDB protocol for MongoDB version 3.0. To install correct version of MongoDB please refer to [this guide](Install-MongoDB.md).

### PostgreSQL

ToroDB works with PostgreSQL version 9.4 or above. Please refer to [this guide](Install-PostgreSQL.md) for instruction on how to install correct version of PostgreSQL.

## Install ToroDB

1. Download the distribution package:

```sh
wget "https://github.com/torodb/torodb/releases/download/v0.40-alpha1/torodb.tar.bz2" -O torodb.tar.bz2
```

2. Extract the distribution files:

```sh
tar xjvf torodb.tar.bz2
```

In this guide we refer to the path where files are extracted with the environment variable `$TOROHOME`.

### PostgreSQL setup

Before running ToroDB with PostgreSQL as backend it is necessary to configure the user that will be responsible to create namespaces, required data types, tables, views and indexes.

Create user torodb (or the one defined by `/backend/postgres/user`):

```sh
psql -c "CREATE USER torodb WITH  SUPERUSER PASSWORD '<your-password>'"
```

Create the database torod (or the one defined by `/backend/postgres/database`):

```sh
psql -c "CREATE DATABASE torod OWNER torodb"
```

## Running ToroDB

To start ToroDB just run the command:

```sh
$TOROHOME/bin/torodb
```

When prompted provide the `<your-password>` for torodb user that connect to PostgreSQL.

At this point to connect to ToroDB just run:

```sh
mongo --port 27018 torod
```

## Configuring ToroDB

ToroDB can be configured by a file in YAML or XML formats by passing argument `-c` and `-x` respectively to the script `$TOROHOME/bin/torodb`. For example to run ToroDB with configuration file `torodb.yml`:

```sh
$TOROHOME/bin/torodb -c torodb.yml
```

To print default configuration script in YAML or XML format use the arguments `-l` an `-lx` respectively. For example to generate default YAML configuration file:

```sh
$TOROHOME/bin/torodb -l > torodb.yml
```

ToroDB connect to the backend database using user `torodb` (that has been created in a previous step). By default ToroDB use the file `$HOME/.toropass` (file path [can be changed in the configuration](Installation-guide.md#postgres-configuration-backendpostgres)) that store the password in .pgpass like style. The password can also be provided when asked at the prompt if the argument `-W` is issued or no password can be found in current configuration.

To get general help pass `--help` argument:

```sh
$TOROHOME/bin/torodb --help
```

Use `--help-param` to get help on all available parameters of the configuration file:

```sh
$TOROHOME/bin/torodb --help-param
```
