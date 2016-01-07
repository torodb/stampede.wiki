# Install MongoDB

This section will describe how to install MongoDB version 3.0. The guide covers various flavours of Linux distribution.

## Check MongoDB version

If you have installed MongoDB version 3.0 you can skip this installation guide.

You can check MongoDB client version running following command:

```sh
mongo --version
```

You can check MongoDB mongod version running following command:

```sh
mongod --version
```

You can check MongoDB mongos version running following command:

```sh
mongos --version
```

## Installing MongoDB on Debian or Ubuntu

To install MongoDB client on Debian or Ubuntu:

```sh
sudo sh -c 'echo "deb http://repo.mongodb.org/apt/ubuntu '$(lsb_release -c -s)'/mongodb-org/3.0 multiverse" > /etc/apt/sources.list.d/mongodb.list'
sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com --recv 7F0CEB10
sudo apt-get update 
sudo apt-get install mongodb-org 
```

## Installing MongoDB on RedHat, CentOS or Fedora

To install MongoDB client on RedHat, CentOS or Fedora (as root):

```sh
cat > /etc/yum.repos.d/mongodb-org-3.0.repo <EOF
[mongodb-org-3.0]
name=MongoDB Repository
baseurl=https://repo.mongodb.org/yum/redhat/$releasever/mongodb-org/3.0/x86_64/
gpgcheck=0
enabled=1
EOF
yum install -y mongodb-org
```
