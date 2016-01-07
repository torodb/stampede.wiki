# How to contribute to ToroDB

This guide provides information and instructions for contributing to ToroDB.

ToroDB is open source, and as such we welcome any external contribution, in the form of feedback, testing, resources, documentation and, of course, code.

## Contribute to ToroDB development

[Pull requests][1] are always welcome.

Please observe the following rules when contributing to ToroDB:

* Post to [ToroDB's developer mailing list][2] with any question or improvements about the source code, to keep the discussion organized within the mailing list.

* Contact us at toro at ToroDB dot com before sending a pull request, to have a contributor agreement signed with us. This is a requirement for your pull request to be merged upstream.

* Changes and pull requests should be performed from the ``devel`` branch, instead of ``master``. Please adhere as much as possible to the apparent style of the code you are editing.

### How to build ToroDB

To contribute to ToroDB development the first step is know how to build ToroDB.

#### Requirements

To build ToroDB you must have installed in your system Java JDK 7 or 8 and Maven 3.3.0 or above

#### Cloning MongoWP repository

Clone our github repository with following command:

```sh
git clone https://github.com/8kdata/mongowp
```

The best way to contribute is switching to devel:

```sh
git fetch
git checkout devel
```

If you are working on a specific task it is a good practice to create a separate branch starting from devel:

```sh
git checkout -b my_branch_meaningfull_name
```

#### Cloning ToroDB repository

Clone our github repository with following command:

```sh
git clone https://github.com/torodb/torodb
```

The best way to contribute is switching to devel:

```sh
git fetch
git checkout devel
```

If you are working on a specific task it is a good practice to create a separate branch starting from devel:

```sh
git checkout -b my_branch_meaningfull_name
```

#### Building MongoWP for development

To build MongoWP and launch basic validation and unit tests run the following command in the project root folder:

```sh
mvn clean install
```

#### Building ToroDB for development

To build ToroDB and launch basic validation and unit tests run the following command in the project root folder:

```sh
mvn clean install
```

#### Checking ToroDB before doing a Pull Request

To build ToroDB and launch extended validation and integration tests run the following command in the project root folder:

```sh
mvn -P safer clean integration-test
```

Those are the same test that [travis][3] will fire after a pull request on github is made. 

If you are working on a particular configuration of ToroDB like using Greenplum or as hidden slave in a Replica Set you may want to activate the environment for that purpose through environment variables:

* `Protocol=Mongo`: Toro will behave as a standalone Mongo (the default).
* `Protocol=MongoReplSet`: Toro will try to attach to a Mongo Replica Set with name `rs1` with master on port 27020.
* `Backend=Postgres`: Toro will use PostgreSQL as the backend (the default).
* `Backend=Greenplum`: Toro will use Greenplum as the backend.

To activate an environment variable for a single test session:

Protocol=MongoReplSet mvn -P safer clean integration-test

#### Building ToroDB deliverables

To build ToroDB with deliverables (.zip and .tar.bz2) run the following command in the project root folder:

```sh
mvn -P assembler clean install
```

This will build deliverables files in folder `torodb/target/dist/` under the project root directory.

### ToroDB architecture

Due to the benefits that a modular architecture provide to a project, ToroDB is organized in modules. Each module is responsible of a specific area of ToroDB. In below sections we will see what are the functions that each module is responsible of and the dependencies between each other.

A good reading for a better understanding on how ToroDB translate documents for relational databases see [this page](How-ToroDB-stores-json-documents-internally).

#### Modules

#### kvdocument-core

This module define a format for internal ToroDB documents. A document has a DAG (direct acyclic graph) structure where each node can be a sub-document, an array or one of the defined types.

#### mongo-converter

This module is used to convert from MongoDB format to the internal document format.

##### torod-code

The torod-core module define the API and models for others ToroDB modules and abstract classes used by implementations.

##### connection

This module implements the API for connections, sessions, cursors and transactions. It maintain a cache of cursor that permit to reuse them between client connections.

#### d2r

This module is responsible to translate client operations that use document to a format more suitable for relational database operations.

#### db-meta-inf

This module is responsible to manage document meta type info that describe how documents are stored in the backend. This module maintain a cache of document type that is used to check if the information is already present in the backend and can be used to filter a query or part of it.

#### db-executors

This module is responsible to manage task executions.

#### mongodb-layer

This module is responsible of translate all MongoDB operations into basic operations for ToroDB using all other modules. This module depends on the [mongowp][4] project.

#### backends

Modules under maven group id `com.torodb.torod.backends` are responsible for final transformation of operation to and from the backends.

##### common

This module define a common abstract implementation of ToroDB's backend API and common interfaces and abstract classes used by each backend implementation.

##### postgresql

This module provide the implementation of ToroDB's backend API for PostgreSQL.

##### backends drivers

Modules under maven group id `com.torodb.torod.backends.drivers` are responsible to provide backend driver for a specific implementation of ToroDB's backend API.

#### Dependencies

![ToroDB modules dependencies](dependencies.png)

## Contribute to ToroDB with your feedback

We try our best to test ToroDB and produce stable and quality software. But in contrast to our efforts some bugs could be unknown to us. For example Mongo have plenty of [3rd party management tools][5] that could not work properly with ToroDB. For this reason your feedback is really appreciated.

If you find any bug or incompatibility:

* Check that the bug or incompatibility is really unknown [searching through issues on github][6].

* If you think the bug or issue is unknown to us, please [fill a bug on github][6].

[1]: https://help.github.com/articles/using-pull-requests/
[2]: https://groups.google.com/forum/#!forum/torodb-dev
[3]: https://travis-ci.org/
[4]: https://github.com/8kdata/mongowp
[5]: https://docs.mongodb.org/ecosystem/tools/administration-interfaces/
[6]: https://github.com/torodb/torodb/issues?utf8=%E2%9C%93&q=is%3Aissue+is%3Aopen+
[6]: https://github.com/torodb/torodb/issues/new