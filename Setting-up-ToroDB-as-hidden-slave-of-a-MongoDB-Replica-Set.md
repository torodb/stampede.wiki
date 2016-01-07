# Setting up ToroDB as an hidden slave of a Mongo Replica Set

ToroDB can be used as an hidden slave to an existing MongoDB Replica Set. Here we will describe how to set up a MongoDB Replica Set with a mongod as master and a torod as the hidden slave.

## Install MongoDB

Please see [this section](Install-MongoDB.md) for how to install MongoDB.

## Setup mongod

This comands will start mongod on port 27017 for a Replica Set named `rs1` with data folder under `/tmp/mongodb` path:

```sh
mkdir -p /tmp/mongodb/rs1-0
mongod --port 27017 --dbpath /tmp/mongodb/rs1-0 --replSet rs1 --smallfiles --oplogSize 128
```

## Setup mongod Replica Set

Execute following command to setup the ReplicaSet named `rs1` with a single master on host `localhost`and port `27017`:

```sh
mongo --host localhost --port 27017 --eval 'rs.initiate({_id:"rs1",members:[{_id:0,host:"localhost:27017"}]})'
```

## Start ToroDB as a hidden slave

Assuming torodb executable is on the PATH and PostgreSQL is configured (as detailed [here](Installation-guide.md)) run following command:


```sh
torodb -p /protocol/mongo/replication/0/replSetName=rs1 -p /protocol/mongo/replication/0/role=HIDDEN_SLAVE -p /protocol/mongo/replication/0/syncSource=localhost:27017 -p /protocol/mongo/net/port=27018 
```

### Configuration file

As a reference this is a sample configuration file that would work with scenario described above:

```javascript
generic:
  logLevel: "INFO"
  connectionPoolSize: 30
  reservedReadPoolSize: 10
protocol:
  mongo:
    net:
      bindIp: "localhost"
      port: 27018
    replication:
    - replSetName: "rs1"
      role: "HIDDEN_SLAVE"
      syncSource: "localhost:27017"
backend:
  postgres:
    host: "localhost"
    port: 5432
    database: "torod"
    user: "torodb"
    toropassFile: "/home/matteom/.toropass"
    applicationName: "toro"
```