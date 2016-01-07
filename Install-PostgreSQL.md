# Install PostgreSQL

This section will describe how to install PostgreSQL version 9.4. The guide covers various flavours of Linux distribution.

## Check PostgreSQL version

If you have installed PostgreSQL version 9.4 or above you can skip this installation guide.

You can check PostgreSQL client version running following command:

```sh
psql --version
```

You can check PostgreSQL server version running following command:

```sh
postmaster --version
```

If postmaster command is not on the path you can search for it using the command:

```sh
find / -name 'postmaster'
```

## Install PostgreSQL on Debian or Ubuntu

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

## Install PostgreSQL on RedHat, CentOS or Fedora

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
