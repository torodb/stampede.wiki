# Setting up ToroDB as an hidden slave of a Mongo Replica Set

ToroDB can be used as an hidden slave to an existing MongoDB replica set. Here we will describe how to set up a MongoDB replica set with a mongod as master and a torod as the hidden slave.

## Setup mongod

Skip this step if you have version 3.0.x of MongoDB installed and available for testing purposes. If you do not want to bother with current MongoDB installation or does not have MongoDB 3.0.x available follow those stepes to install MongoDB from scratch in /tmp folder (assuming you are using Ubuntu 12.04 on x86_64 architecture, change the link above if you are using a different linux distribution or architecture):

```sh
wget http://downloads.mongodb.org/linux/mongodb-linux-x86_64-ubuntu1204-3.0.8.tgz -O /tmp/mongodb.tgz
tar xvf /tmp/mongodb.tgz
export PATH=$(ls -d $PWD/mongodb-linux-*)/bin:$PATH
mkdir -p /tmp/mongodb/rs1-0
mongod --port 27017 --dbpath /tmp/mongodb/rs1-0 --replSet rs1 --smallfiles --oplogSize 128
```

## Setup mongod replica set

Ensure that mongod is up and running on port 27017 and execute following command:

```sh
mongo --host localhost --port 27017 --eval 'rs.initiate({_id:"rs1",members:[{_id:0,host:"localhost:27017"}]})'
```

## Start ToroDB as a hidden slave for MongoDB

Assuming torodb executable is on the PATH and PostgreSQL is configured (as detailed [here](ToroDB-Installation-Guide)) run following command:


```sh
torodb -p /protocol/mongo/replication/0/replSetName=rs1 -p /protocol/mongo/replication/0/role=HIDDEN_SLAVE -p /protocol/mongo/replication/0/syncSource=localhost:27017 -p /protocol/mongo/net/port=27018 
```