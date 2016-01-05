# Getting started with ToroDB

This guide provides information for getting started with ToroDB. The guide covers various flavours of Linux distribution.

## Install the ToroDB binaries on the host

1. Download or copy the distribution file to the machine that will host ToroDB.
2. Unzip the distribution file:

```sh
unzip torodb.zip
```

In this guide we refer to the path where files are extracted with the environment variable $TOROHOME.

## About the ToroDB installation

This is the structure that will be created under folder $TOROHOME:

* bin — This directory contains the ToroDB scripts to run the server.
* repo — This directory contains the ToroDB Java libraries.

## Install PostgreSQL

To run ToroDB it is necessary to install PostgreSQL version 9.4 or above.

### Install PostgreSQL on Debian or Ubuntu

To install the official PostgreSQL repository:

```sh
sudo sh -c 'echo "deb http://apt.postgresql.org/pub/repos/apt/ '$(lsb_release -c -s)'-pgdg main" > /etc/apt/sources.list.d/pgdg.list'
wget --quiet -O - https://www.postgresql.org/media/keys/ACCC4CF8.asc | sudo apt-key add -
sudo apt-get update 
```

To install PostgreSQL 9.4:

```sh
sudo apt-get install postgresql-9.4
```

After installing to run psql commands you must switch to postgres user:

```sh
sudo -u postgres -s
``` 

### Install PostgreSQL on RedHat, CentOS or Fedora

To install the official PostgreSQL repository (as root):

```sh
yum install http://yum.postgresql.org/9.4/redhat/rhel-6-x86_64/pgdg-redhat94-9.4-1.noarch.rpm
``` 

To install PostgreSQL 9.4 (as root):

```sh
yum install postgresql94-server postgresql94-contrib
service postgresql-9.4 initdb
chkconfig postgresql-9.4 on 
``` 

 or, on Fedora 19 and other later derived distributions (as root):

```sh
yum install postgresql94-server postgresql94-contrib
/usr/pgsql-9.4/bin/postgresql94-setup initdb
systemctl enable postgresql-9.4.service
systemctl start postgresql-9.4.service 
``` 

## Configure PostgreSQL

Before running ToroDB it is necessary to configure the PostgreSQL user that will be responsible to create namespaces, required data types, tables and indexes.

Create user torodb (this is default user name, see ToroDB configuration to use a different name):

```sh
psql -c "CREATE USER torodb WITH  SUPERUSER PASSWORD '<your-password>'";
```

Create the database torod (this is default database name, see ToroDB configuration to use a different name):

```sh
psql -c "CREATE DATABASE torod OWNER torodb";
```

## Installing MongoDB client

At the moment ToroDB only support MongoDB client version 3.0.x. If you have installed mongo client version 3.0.x you can skip this section. You can check it running following command:

```sh
mongo --version
```

### Installing MongoDB client on Debian or Ubuntu

To install MongoDB client on Debian or Ubuntu:

```sh
sudo sh -c 'echo "deb http://repo.mongodb.org/apt/ubuntu '$(lsb_release -c -s)'/mongodb-org/3.0 multiverse" > /etc/apt/sources.list.d/mongodb.list'
sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com --recv 7F0CEB10
sudo apt-get update 
sudo apt-get install mongodb-org-shell 
``` 

### Installing MongoDB client on RedHat, CentOS or Fedora


To install MongoDB client on RedHat, CentOS or Fedora (as root):

```sh
cat > /etc/yum.repos.d/mongodb-org-3.0.repo <EOF
[mongodb-org-3.0]
name=MongoDB Repository
baseurl=https://repo.mongodb.org/yum/redhat/$releasever/mongodb-org/3.0/x86_64/
gpgcheck=0
enabled=1
EOF
yum install -y mongodb-org-shell
``` 

## Running ToroDB

To start ToroDB just run the command:

```sh
$TOROHOME/bin/torodb
```

When prompted provide the <your-password> for torodb user that connect to PostgreSQL.

At this point to connect to ToroDB just run:

```sh
mongo --port 27018 torod
```

## Configuring ToroDB

ToroDB can be configured by a file in YAML or XML formats by passing argument -c and -x respectively to the script $TOROHOME/bin/torodb. For example to run ToroDB with configuration file torodb.yml:

```sh
$TOROHOME/bin/torodb -c torodb.yml
```

To print default configuration script in YAML or XML format use the arguments -l an -lx respectively. For example to generate default YAML configuration file:

```sh
$TOROHOME/bin/torodb -l > torodb.yml
```

ToroDB connect to the backend database using user torodb (that has been created in a previous step). By default ToroDB use the file $HOME/.toropass (file path can be configured in the configuration) that store the password in .pgpass like style. The password can also be provided when asked at the prompt if the argument -W is issued or no password can be found in current configuration.

To get general help pass --help argument:

```sh
$TOROHOME/bin/torodb --help
```

Use --help-param to get help on all available parameters of the configuration file:

```sh
$TOROHOME/bin/torodb --help-param
```
