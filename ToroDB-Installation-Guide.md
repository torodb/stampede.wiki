This guide provides information and instructions for installing and running ToroDB. This guide assumes knowledge of Linux/Unix system administration, database management systems, database administration, and structured query language (SQL).

## Install the ToroDB binaries on the host

1. Download or copy the distribution file to the machine that will host ToroDB.
2. Unzip the distribution file:

```sh
# unzip torodb.zip
```

In this guide we refer to the path where files are extracted with the environment variable $TOROHOME.

## About the ToroDB installation

bin — This directory contains the ToroDB scripts to run the server.
repo — This directory contains the ToroDB Java libraries.

## Configure PostgreSQL

Before running ToroDB it is necessary to configure the PostgreSQL user that will be responsible to create namespaces, required data types, tables and indexes.

Create user torodb (this is default user name, see ToroDB configuration to use a different name):

```sh
=# CREATE USER torodb WITH  SUPERUSER PASSWORD '<your-password>';
```

Create the database torod (this is default database name, see ToroDB configuration to use a different name):

```sh
=# CREATE DATABASE torod OWNER ADMIN torodb;
```

## Running ToroDB

The script $TOROHOME/bin/torodb permit to run ToroDB. ToroDB can be configured by a configuration file written in YAML or XML formats by passing argument -c and -x respectively to the script $TOROHOME/bin/torodb. For example to run ToroDB with configuration file torodb.yml:

```sh
$ $TOROHOME/bin/torodb -c torodb.yml
```

To print default configuration script in YAML or XML format use the arguments -l an -lx respectively. For example to generate default YAML configuration file:

```sh
$ $TOROHOME/bin/torodb -l > torodb.yml
```

ToroDB connect to the backend database using user torodb (that has been created in previous step). By default ToroDB use the file $HOME/.toropass (file path can be configured in the configuration) that store the password in .pgpass like style. The password can also be provided when asked at the prompt if the argument -W is issued.

To get general help pass --help argument:

```sh
$ $TOROHOME/bin/torodb --help
```

Use --help-param to get help on all available parameters of the configuration file:

```sh
$ $TOROHOME/bin/torodb --help-param
```
