# ToroDB Installation guide

This guide provides information and instructions for installing and running ToroDB with multiple configurations. This guide assumes knowledge of Linux/Unix system administration, database management systems, database administration, and structured query language (SQL).

## Pre-requisites

### Java

ToroDB is a Java application and requires a Java Virtual Machine 7 (or above) to run. It has been mainly tested, and its recommended, to run it with Oracle JRE 8. Check your Java version with the following command:

```sh
java -version
```

#### MongoDB

ToroDB does not require a Mongo server, unless you want to run ToroDB as a secondary node, replicating from a MongoDB replicaset.
Currently, ToroDB only supports MongoDB's protocol for MongoDB version 3.0. Please refer to [this guide](Install-MongoDB) for instructions on installing MongoDB.

#### PostgreSQL

ToroDB works with PostgreSQL version 9.4 or above. Version 9.5, recently released, is recommended. Please refer to [this guide](Install-PostgreSQL) for instructions on how to install PostgreSQL.


## Install ToroDB binaries

1. Download ToroDB's [latest release](https://github.com/torodb/torodb/releases/latest) and extract the distribution files (YMMV):

```sh
curl -O https://github.com/torodb/torodb/releases/download/REPLACE-WITH-LATEST-RELEASE/torodb.tar.bz2
tar xjf torodb.tar.bz2
```

You may install it under `/opt` or any other system directory if you have administrator rights. In the remaining of this guide, we will refer to this directory as `$TOROHOME`.

This is the structure that will be created under folder `$TOROHOME`:

* `bin` — This directory contains the ToroDB scripts to run the server.
* `repo` — This directory contains the ToroDB Java libraries.

## Running ToroDB

Run the script `$TOROHOME/bin/torodb` (or torodb.bat if you are on Windows) to launch ToroDB. ToroDB may use a configuration file written in YAML or XML formats (command line arguments `-c` or `-x`, respectively). It is also possible to print a default ToroDB configuration in YAML or XML format using the arguments `-l` or `-lx`, respectively. For example, to generate a default YAML configuration file do:

```sh
$TOROHOME/bin/torodb -l > torodb.yml
```

You can then edit and launch ToroDB with this configuration file:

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

To get general help use `--help` argument:

```sh
$TOROHOME/bin/torodb --help
```

Use `--help-param` to get help on all available parameters of the configuration file:

```sh
$TOROHOME/bin/torodb --help-param
```


## ToroDB's configuration

ToroDB's configuration is just a hierarchical key-value document, in other words, a tree. As already explained, it supports both YAML and XML file formats. Configuration is split into three main sections:

* generic: this section is independent from other sections or affect all of them
* protocol: this section define how clients connects to ToroDB
* backend: this section define how ToroDB connect to the backend server

To refer to a specific section or parameter we use the [Json Pointer standard notation](http://tools.ietf.org/html/draft-ietf-appsawg-json-pointer-03). In brief, just use a slash `/` to identify the path from the root configuration object to the desired node. For example, to identify the logLevel parameter in the generic section, the path would be: `/generic/logLevel`. Use this notation followed by the equal character `=` and a value to override any configuration value via the command line, using the `-p` option:

```sh
$TOROHOME/bin/torodb -p /generic/logLevel=WARNING
```

You can overwrite multiple parameters repeating option `-p`:

```sh
$TOROHOME/bin/torodb -p /generic/logFile=torodb.log -p /generic/logLevel=WARNING
```

You may use single quotes around the path and value if you need to specify a (double) quoted value:

```sh
$TOROHOME/bin/torodb -p '/generic/logLevel="WARNING"'
```


### Generic configuration `/generic`

#### Logging

ToroDB is written in Java, so its configuration will be familiar to those used to work with Java logging. Here is the list of parameters that may be configured:

* `/generic/logLevel`: `[NONE|INFO|ERROR|WARNING|DEBUG|TRACE]` # Specify the general log level for log messages
* `/generic/logFile`: `<string>` # Specify the path of the file where logs will be written to
* `/generic/logPackages/<string>`: `[NONE|INFO|ERROR|WARNING|DEBUG|TRACE]` # Specify the log level for a determined Java package (for example com.torodb)
* `/generic/logbackFile`: `<string>` # Specify the path for the logback file used to configure the logging. This will override other logging configurations. See below.

ToroDB uses [logback library](http://logback.qos.ch/) to handle logging. The log levels used for `/generic/logLevel` and `/generic/logPackages` are listed below, ordered from lower to higher:

* `NONE`: no logging at all
* `INFO`: only information messages
* `ERROR`: error messages and lower level messages
* `WARNING`: warning messages and lower level messages
* `DEBUG`: debug messages and lower level messages
* `TRACE`: trace messages and lower level messages

#### Connection pool configuration

ToroDB uses a connection pool, used by the backend to get connections. It can be configured by setting:

* `/generic/connectionPoolSize`: `<integer>` # Maximum number of connections to the database. It must be higher or equal than 3
* `/generic/reservedReadPoolSize`: `<integer>` # Reserved connections that will be reserved to store global (read) cursors. It must be lower than total connections minus 2

ToroDB connects to the backend using three types of connections (this is why the minimum required for `/generic/connectionPoolSize` parameter is 3):

* Management connections: used to manage metadata and DDL commands of the database (automatically performed by ToroDB) 
* Write connections: this type of connections are used to write data to the database (INSERT, UPDATE and DELETE)
* Read connections: perform reads from the database (SELECT)

A cursor in MongoDB's protocol maintains a connection open to the database until the client directly close it or until a timeout is reached. While ToroDB closes cursors when queries are finished, it is important to configure `/generic/reservedReadPoolSize` so that the required number or concurrent open cursors can be achieved. Make sure this number is also lower than your database maximum number of connections.


### Protocol configuration `/protocol`

As a client (frontend) interface, ToroDB currently supports the MongoDB protocol.

#### Mongo protocol `/protocol/mongo`

Use the configuration on this section to activate the MongoDB protocol listener.

##### Net `/protocol/mongo/net`

* `/protocol/mongo/net/bindIp`: `<string>` # The host or IP associated to the interface where clients will connect to. Use `*` to specify any interface. Default value is `localhost`
* `/protocol/mongo/net/port`: `<integer>` # The port where the clients will connect to. Default value is `27018`

##### Replication `/protocol/mongo/replication`

Only use if you want ToroDB to be a read-only replica of a MongoDB replicaset. It is not active by default.

* `/protocol/mongo/replication/<index>/replSetName`: `<string>` # The name of the MongoDB Replica Set that this ToroDB instance will join. Default value is `rs1`.
* `/protocol/mongo/replication/<index>/role`: `[HIDDEN_SLAVE]` # The role that this instance will assume in the replica set. Default value (and only supported value so far) is `HIDDEN_SLAVE`
* `/protocol/mongo/replication/<index>/syncSource`: `<string>` # The host and port (<host>:<port>) of the node from ToroDB has to replicate. If this node must run as primary, this paramenter must not be defined.

Actually ToroDB can be connected to a unique mongo Replica Set as a hidden slave (`HIDDEN_SLAVE`). This means that the ToroDB instance will not participate in voting and can not be elected as master. However, both behaviors will be implemented in future releases.

Please refer to [this guide](Setting-up-ToroDB-as-hidden-slave-of-a-MongoDB-Replica-Set.md) to setup ToroDB as a hidden slave of a Mongo Replica Set.


### Backend configuration `/backend`

ToroDB currently supports PostgreSQL as a backend. There may be other supported backends in the future.

#### Postgres configuration `/backend/postgres`

ToroDB support PostgreSQL version 9.4 and above. Version 9.5 is recommended. Postgres configuration options:

* `/backend/postgres/host`: `<string>` # The host or ip that will be used to connect. Default value is `localhost`
* `/backend/postgres/port`: `<integer>` # The port that will be used to connect. Default value is `5432`
* `/backend/postgres/database`: `<string>` # The database that will be used. Default value is `torod`
* `/backend/postgres/user`: `<string>` # The user that will be used to connect. Default value is `torodb`
* `/backend/postgres/toropassFile`: `<string>` # You can specify a file that use [.pgpass](http://www.postgresql.org/docs/current/static/libpq-pgpass.html) syntax: `<host>:<port>:<database>:<user>:<password>` (may have multiple lines). File permissions must be 0600. Default value is `$HOME/.toropass`
* `/backend/postgres/applicationName`: `<string>` # The application name used by driver to connect. Default value is `toro`. This value is useful to identify which application is using which connection and may be queried --in pg_stat_activity, for instance.

ToroDB connects to the backend database using the specified user and by default the file `$HOME/.toropass` (or the path defined by `/backend/postgres/toropassFile`). The password can also be provided when asked at the prompt if the argument `-W` is passed or no password can be found in current configuration.

While there's no specific PostgreSQL configuration requirement, you are encouraged to read this FAQ's question for further information: ["How do I optimally configure PostgreSQL for ToroDB?"](FAQ#how-do-i-optimally-configure-postgresql-for-torodb).

##### PostgreSQL setup

Before running ToroDB with PostgreSQL as backend, it is necessary to configure the user that will be responsible to create namespaces, required data types, tables, views and indexes.

Create user torodb (or the one defined by `/backend/postgres/user`):

```sh
psql -c "CREATE USER torodb WITH SUPERUSER PASSWORD '<your-password>'"
```

Create the database torod (or the one defined by `/backend/postgres/database`):

```sh
psql -c "CREATE DATABASE torod OWNER torodb"
```
