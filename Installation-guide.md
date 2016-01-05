# ToroDB Installation guide

This guide provides information and instructions for installing and running ToroDB with multiple configurations. This guide assumes knowledge of Linux/Unix system administration, database management systems, database administration, and structured query language (SQL).

## Requisites

ToroDB is a Java application and requires Java Virtual Machine 7 or 8 to run (we suggest using Oracle JRE 8). To check installed Java Virtual Machine use following command:

```sh
java -version
```

In default configuration ToroDB works with PostgreSQL version 9.4 or above and accept connection from mongo clients version 3.0.x.

To check installed PostgreSQL server version locate the postmaster executable with:

```sh
find / -name 'postmaster'
```

and run:

```sh
postmaster --version
```

To check installed mongo client version run:


```sh
mongo --version
```

## Install the ToroDB binaries on the host

1. Download or copy the distribution file to the machine that will host ToroDB.

```sh
wget "https://github.com/torodb/torodb/releases/download/v0.40-alpha1/torodb.tar.bz2" -O torodb.tar.bz2
```

2. Extract the distribution files:

```sh
tar xjvf torodb.tar.bz2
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

```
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

### Installing MongoDB client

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

## ToroDB Configuration

ToroDB configuration is structured in a tree. Thanks to that the YAML and XML format are perfect to define ToroDB configuration. The ToroDB configuration tree is split into three principal sections:

* generic: this section is independent from other sections or affect across all of them.
* protocol: this section define how clients connects to ToroDB
* backend: this section define how ToroDB connect to the backend server.

To indicate a specific section or parameter we use the Json Pointer standard notation ([http://tools.ietf.org/html/draft-ietf-appsawg-json-pointer-03]). In brief this notation uses slash characters `/` to split path nodes and to identify the root node (with the first `/`). For example to identify the logLevel parameter in the generic section the Json Pointer would be: `/generic/logLevel`

The same notation followed by an equal character `=` and a value in YAML format is used to define a configuration parameter from the command line using the `-p` option:

```sh
$TOROHOME/bin/torodb -p /generic/logLevel=WARNING
```

is the same that (due to YAML value notation):

```sh
$TOROHOME/bin/torodb -p '/generic/logLevel="WARNING"'
```

### Generic configuration `/generic`

#### Logging

ToroDB is written in Java so this configuration will be familiar to those familiar with Java logging. Here is the list of parameters that configure logging:

* `/generic/logLevel`: `[NONE|INFO|ERROR|WARNING|DEBUG|TRACE]` # Specify the level of the messages to show in the logs.
* `/generic/logFile`: `<string>` # Specify the path of the file where logs will be written. The file is a simple
* `/generic/logPackages/<string>`: `[NONE|INFO|ERROR|WARNING|DEBUG|TRACE]` # Specify the level of the messages for a determined Java package (for example com.torodb) to show in the logs.
* `/generic/logbackFile`: `<string>` # Specify the path for the logback file used to configure the logging. Overwrite other logging configurations. See below.

ToroDB use the [logback library][1] to handle logging of messages. The log levels used for `/generic/logLevel` and `/generic/logPackages` are listed below ordered by level from lower to higher:

* `NONE`: no logging at all will be output in the logs.
* `INFO`: only information messages will be output in the logs.
* `ERROR`: error messages and lower level messages will be output in the logs.
* `WARNING`: warning messages and lower level messages will be output in the logs.
* `DEBUG`: debug messages and lower level messages will be output in the logs.
* `TRACE`: trace messages and lower level messages will be output in the logs.

#### Connection pool configuration

This section permit to define the connection pool parameters used by backend:

* `/generic/connectionPoolSize`: `<integer>` # Maximum number of connections to establish to the database. It must be higher or equal than 3
* `/generic/reservedReadPoolSize`: `<integer>` # Reserved connections that will be reserved to store global cursors. It must be lower than total connections minus 2

ToroDB connect to the backend using three types of connections (this is why the minimum required for `/generic/connectionPoolSize` parameter is 3):

* Management connections: this type of connections is responsible of manage collections of documents metadata and to affect the structure of the database permitting creation of new namespaces, tables, indexes and views.
* Write connections: this type of connections are used to write data to the database (that are INSERT, UPDATE and DELETE SQL commands for a RDBMs backend)
* Read connections: this type of connections are used to read data from the database (that are SELECT SQL commands for a RDBMs backend)

A cursor used in Mongo protocol maintain a connection open to the database until the client directly close it or until a timeout is reached. So is important to configure `/generic/reservedReadPoolSize` so that the required number or concurrent open cursors can be achieved.

### Protocol configuration `/protocol`

ToroDB actually only support Mongo protocol.

#### Mongo protocol `/protocol/mongo`

Specifying this section activate the mongo protocol so that mongo clients can connect to ToroDB.

##### Net `/protocol/mongo/net`

This section permit to define the entry point for mongo clients:

* `/protocol/mongo/net/bindIp`: `<string>` # The host or IP associate to the interface where clients will connect to. Use * to specify any interface. Default value is localhost
* `/protocol/mongo/net/port`: `<integer>` # The port where the clients will connect to. Default value is 27018

##### Replication `/protocol/mongo/replication`

Below there are the parameters that can be specified to define how ToroDB participate in one or more mongo Replica Set. In default configuration there is no replication configured.

* `/protocol/mongo/replication/<index>/replSetName`: `<string>` # The name of the MongoDB Replica Set where this instance will attach. Default value is `rs1`.
* `/protocol/mongo/replication/<index>/role`: `[HIDDEN_SLAVE]` # The role that this instance will assume in the replica set. Default value is `HIDDEN_SLAVE`
* `/protocol/mongo/replication/<index>/syncSource`: `<string>` # The host and port (<host>:<port>) of the node from ToroDB has to replicate. If this node must run as primary, this paramenter must not be defined.

Actually ToroDB can be connected to a unique mongo Replica Set as an hidden slave (`HIDDEN_SLAVE`). This mean that the ToroDB instance will not participate in voting and can not be elected as master.

Please refer to [this guide](Setting-up-ToroDB-as-hidden-slave-of-a-Mongo-Replica-Set.md) to setup ToroDB as a hidden slave of a Mongo Replica Set.

### Backend configuration `/backend`

It is possible to chose between one of the provided backends. Actually ToroDB provide PostgreSQL as the default backend. Shortly the Greenplum backend will be available as an alternative.

#### Postgres configuration `/backend/postgres`

ToroDB support PostgreSQL version 9.4 and above has a backend and is the default option. Those are the configuration parameters for PostgreSQL:

* `/backend/postgres/host`: `<string>` # The host or ip that will be used to connect. Default value is localhost
* `/backend/postgres/port`: `<integer>` # The port that will be used to connect. Default value is 5432
* `/backend/postgres/database`: `<string>` # The database that will be used. Default value is torod
* `/backend/postgres/user`: `<string>` # The user that will be used to connect. Default value is torodb
* `/backend/postgres/toropassFile`: `<string>` # You can specify a file that use .pgpass syntax: <host>:<port>:<database>:<user>:<password> (can have multiple lines). Default value is $HOME/.toropass
* `/backend/postgres/applicationName`: `<string>` # The application name used by driver to connect. Default value is toro

ToroDB connect to the backend database using specified user and by default the file `$HOME/.toropass` (or the path defined by `/backend/postgres/toropassFile`) that store the password in .pgpass like style. The password can also be provided when asked at the prompt if the argument `-W` is issued or no password can be found in current configuration.

##### PostgreSQL setup

Before running ToroDB with PostgreSQL as backend it is necessary to configure the user that will be responsible to create namespaces, required data types, tables, views and indexes.

Create user torodb (or the one defined by `/backend/postgres/user`):

```sh
psql -c "CREATE USER torodb WITH  SUPERUSER PASSWORD '<your-password>'"
```

Create the database torod (or the one defined by `/backend/postgres/database`):

```sh
psql -c "CREATE DATABASE torod OWNER torodb"
```

#### Greenplum configuration `/backend/greenplum`

As of now Greenplum as ToroDB backend is not supported yet. Hopefully support for this backend will be added shortly. The configuration section is actually a stub copy of the `/backend/postgres` section. If you try this configuration ToroDB will throw an exception wining this is not supported yet. Please be patient! :)

## Running ToroDB

The script `$TOROHOME/bin/torodb` permit to run ToroDB. ToroDB can be configured by a configuration file written in YAML or XML formats by passing argument `-c` and `-x` respectively to the script `$TOROHOME/bin/torodb`. It is also possible to print the current ToroDB configuration in YAML or XML format using the arguments `-l` an `-lx` respectively. For example to generate default YAML configuration file:

```sh
$TOROHOME/bin/torodb -l > torodb.yml
```

You can then edit and use it:

```sh
$TOROHOME/bin/torodb -c torodb.yml
```

This is an example of the default ToroDB configuration file in YAML format:

```javascript
generic:
  logLevel: "INFO"
  logFile: null
  connectionPoolSize: 30
  reservedReadPoolSize: 10
  logPackages: null
  logbackFile: null
protocol:
  mongo:
    net:
      bindIp: "localhost"
      port: 27018
    replication: null
backend:
  postgres:
    host: "localhost"
    port: 5432
    database: "torod"
    user: "torodb"
    toropassFile: "/home/ubuntu/.toropass"
    applicationName: "toro"
```

And this is the same configuration file in XML format:

```xml
<config>
  <generic>
    <logLevel>INFO</logLevel>
    <logFile/>
    <connectionPoolSize>30</connectionPoolSize>
    <reservedReadPoolSize>10</reservedReadPoolSize>
    <logPackages/>
    <logbackFile/>
  </generic>
  <protocol>
    <mongo>
      <net>
        <bindIp>localhost</bindIp>
        <port>27018</port>
      </net>
    </mongo>
  </protocol>
  <backend>
    <postgres>
      <host>localhost</host>
      <port>5432</port>
      <database>torod</database>
      <user>torodb</user>
      <toropassFile>/home/matteom/.toropass</toropassFile>
      <applicationName>toro</applicationName>
    </postgres>
  </backend>
</config>
```

You can overwrite any configuration parameter using command line option `-p` followed by a Json Pointer, an equals character `=` and a value in YAML format. For example to specify a log file you can write:

```sh
$TOROHOME/bin/torodb -c /generic/logFile=torodb.log
```

You can overwrite multiple parameters repeating option `-p`:

```sh
$TOROHOME/bin/torodb -c /generic/logFile=torodb.log -c /generic/logLevel=WARNING
```

To get general help pass `--help` argument:

```sh
$TOROHOME/bin/torodb --help
```

Use `--help-param` to get help on all available parameters of the configuration file:

```sh
$TOROHOME/bin/torodb --help-param
```

[1]: http://logback.qos.ch/