# How to build ToroDB

This guide provides information and instructions for building ToroDB.

## Requirements

To build ToroDB you must have installed in your system Java JDK 7 or 8 and Maven 3.3.0 or above

## Cloning ToroDB repository

Clone our github repository with following command:

```sh
git clone https://github.com/torodb/torodb
```

## Building ToroDB for development

To build ToroDB and launch basic validation and unit tests run the following command in the project root folder:

```sh
mvn clean install
```

## Building ToroDB before doing a Pull Request

To build ToroDB and launch extended validation and integration tests run the following command in the project root folder:

```sh
mvn -P safer clean install
```

## Building ToroDB deliverables

To build ToroDB with deliverables (.zip and .tar.bz2) run the following command in the project root folder:

```sh
mvn -P assembler clean install
```

This will build deliverables files in folder `torodb/target/dist/` under the project root directory.
