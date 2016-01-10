__Table of Contents__
<!--
To update the TOC,
open a debugging console on the FAQ.md page on GitHub
and execute:
  console.log($('#wiki-body>div>h3').map(function(i){
    var txt = $(this).text();
    var href= $(this).find('a').attr('href');
    return "- [" + txt.trim() + "](" + href + ")";
  }).get().join('\n'));

Paste the results below, replacing existing contents.
-->
- [Why that name?](#why-that-name)
- [How do I use ToroDB? What drivers, GUIs, client programs do I need to use?](#how-do-i-use-torodb-what-drivers-guis-client-programs-do-i-need-to-use)
- [What are the main advantages of ToroDB over MongoDB?](#what-are-the-main-advantages-of-torodb-over-mongodb)
- [I already have MongoDB, what does ToroDB offer to me?](#i-already-have-mongodb-what-does-torodb-offer-to-me)
- [I already have a RDBMS, what does ToroDB offer to me?](#i-already-have-a-rdbms-what-does-torodb-offer-to-me)
- [If ToroDB uses PostgreSQL, why not just base it on jsonb?](#if-torodb-uses-postgresql-why-not-just-base-it-on-jsonb)
- [Do I need to design a table schema to use ToroDB?](#do-i-need-to-design-a-table-schema-to-use-torodb)
- [If tables are created automatically, are there any use cases where large number of tables will be created? Will that impact performance?](#if-tables-are-created-automatically-are-there-any-use-cases-where-large-number-of-tables-will-be-created-will-that-impact-performance)
- [What about ToroDB's performance?](#what-about-torodbs-performance)
- [What databases does ToroDB support as backends? Are there any plans to support other backends?](#what-databases-does-torodb-support-as-backends-are-there-any-plans-to-support-other-backends)
- [What MongoDB features are currently not supported in ToroDB?](#what-mongodb-features-are-currently-not-supported-in-torodb)
- [What ToroDB features are not implemented in MongoDB?](#what-torodb-features-are-not-implemented-in-mongodb)
- [How does ToroDB map databases, collections and data to the relational database?](#how-does-torodb-map-databases-collections-and-data-to-the-relational-database)
- [How do I optimally configure PostgreSQL for ToroDB?](#how-do-i-optimally-configure-postgresql-for-torodb)
- [How should I architect a system with ToroDB? Should ToroDB and the database be co-located or not?](#how-should-i-architect-a-system-with-torodb-should-torodb-and-the-database-be-co-located-or-not)
- [What are the advantages of using ToroDB as a BI Connector?](#what-are-the-advantages-of-using-torodb-as-a-bi-connector)
- [What is ToroDB's license?](#what-is-torodbs-license)
- [What is MongoWP and how is it related to ToroDB?](#what-is-mongowp-and-how-is-it-related-to-torodb)
- [What other open source components does ToroDB use?](#what-other-open-source-components-does-torodb-use)
- [How can I contribute to ToroDB?](#how-can-i-contribute-to-torodb)

### Why that name? 

Toro means *bull* in Spanish. ToroDB was founded in Madrid, Spain, by [8Kdata](https://8kdata.com). It is the very first general-purpose database software ever built by a Spanish entity. We are very proud of this fact and wanted to name it after a well-known symbol of Spain, the *toro*. And the toro is a fast, solid, strong, but noble animal. Just like ToroDB. 


### How do I use ToroDB? What drivers, GUIs, client programs do I need to use? 

Since ToroDB natively implements the MongoDB wire protocol and the MongoDB API, you can basically use the same drivers, GUIs and client programs that you would use with MongoDB. ToroDB does *not* provide any additional driver or tools. Just use the MongoDB ones, including the drivers. If you happen to find any compatibility issue, please [file a bug][1].


### What are the main advantages of ToroDB over MongoDB? 

- **Significant disk and I/O savings**. Databases are usually I/O-bottlenecked, and ToroDB reduces I/O and disk usage by 30%-70% *before* compression, thanks to the smart use of the document-to-relational mapping algorithms. 

- **Native SQL layer**. All data is stored in relational tables, so you may use pure SQL to perform your complex queries. No connectors, no transformation required, no limited, SQL-ish language provided: pure, advanced SQL for your queries. You could either connect directly to the underlying database or run pure SQL with ToroDB's sql-select command on top of MongoDB's API. 

- **Efficient non-indexed (like aggregated) queries**. ToroDB automatically partitions your data by "type" --where "type" is the “shape” of your documents. With this information, ToroDB needs to check only the given subset (partitions) of the data that relate to your query, based on the shape (attributes, levels of depth) of the query. This results in queries scanning subsets of your database rather than full scans, which lead to significantly faster (up to orders of magnitude) queries. 

- **Mix-and-match relational data with your unstructured data**. Since data is stored in relational tables in a RDBMS, you may co-locate your pure relational data with the (automatically managed) ToroDB tables. You could then query (with SQL) either datasets, even joining data across them. 

- **Transactions**. Since ToroDB uses a RDBMS as a backend, which supports transactions, ToroDB is already using multi-document transactions internally. Some operations use implicit transactions to achieve multi-document atomic operations (like MongoDB's batch operations, which become atomic in ToroDB). Support for explicit, user-initiated transactions will be added in a future release. 

- **Huge ecosystem of DBA tools**. Since data storage is performed by a RDBMS, you may connect to the RDBMS with your favorite DBA tool. The management and operational tools ecosystem for relational databases is significantly larger and richer than the ones available for MongoDB or other NoSQL databases. 


### I already have MongoDB, what does ToroDB offer to me? 

You could either replace MongoDB by ToroDB, or use ToroDB as a secondary in a MongoDB replica set: 

- **ToroDB as a MongoDB replacement**. You will enjoy all the advantages explained before, including reduced disk space, faster aggregate queries and pure SQL compatibility. However, as of today, ToroDB does not support replication to other MongoDB or ToroDB nodes, nor sharding. Both features will be present in future releases. You may still use PostgreSQL's fantastic streaming replication to achieve similar goals. 

- **ToroDB as your analytics database and SQL connector**. ToroDB may act as a secondary in a MongoDB replica set, as it supports replicating from a MongoDB primary (or secondary). This allows you to set up a hidden ToroDB secondary which will replicate all of your MongoDB data without impacting your cluster. Then you will have all your data perfectly structured in relational tables, and you will be able to query it with advanced SQL and use BI tools without modification or intermediate steps. This setup is very valuable to perform analytics and data warehousing on MongoDB data with SQL. 


### I already have a RDBMS, what does ToroDB offer to me? 

ToroDB brings you compatibility with a well-known, widely used, NoSQL API: the MongoDB API. Even if your RDBMS already supports some form of unstructured data (like PostgreSQL's jsonb type), it doesn't support a pure NoSQL API like MongoDB's. With ToroDB, you can have your relational data with a SQL API, and also unstructured data via MongoDB's API. Keep your management tools, servers, stacks and certifications: you no longer need a new (NoSQL) database to offer a NoSQL interface to your users / organization. 

ToroDB also supports MongoDB replication, and can replicate live --asynchronously-- from one or more MongoDB replica sets. So you can use your RDBMS as an endpoint for MongoDB data, and become the centerpiece of a heterogeneus database environment, where all data converges, and where all data is connected to the huge ecosystem of SQL tools. 


### If ToroDB uses PostgreSQL, why not just base it on jsonb? 

jsonb is a really cool data type for PostgreSQL, with a rich function set support that allows JSON data in a regular column, and it supports advanced indexing. jsonb was intended to allow adding some unstructured column(s) to your relational tables, and it fits really well for that purpose. But ToroDB's design and goals go way beyond jsonb's: 

- Transform your unstructured data to a relational design, that leads to significant improvements in storage/IO/cache, having data partitioned by "type" and automatic data normalization. 

- Provide native support for a NoSQL API --like ToroDB does with MongoDB's wire protocol and query API-- so you could directly use your MongoDB drivers, code and tools to interface with the database. 

- Offer replication and sharding the same way NoSQL does (like replicating from a MongoDB replica set). 

- Support non-PostgreSQL backends. While we love PostgreSQL, one size does not fit all, and other people have different requirements or different environments, like MPP (Massively Parallel) databases, in-memory solutions or just different stacks.
 
Still, ToroDB uses a little bit of jsonb internally: to represent arrays of scalar values; and to represent the _structure_ table, which stores the "shape" ("type") of the documents in the collection. 


### Do I need to design a table schema to use ToroDB? 

**No, you don't.**

Just use ToroDB as you would use MongoDB. Collections are implicitly created (though you can also create them with the `createCollection` command), as well as the internal tables that support the document data itself. 

Indeed, some users use ToroDB to normalize their unstructured data. Say that you want to design some relational data but the schema is not very clear at design time or will evolve quickly. Then a good suggestion is to store data as a JSON type in your database (like jsonb in PostgreSQL) for a while. When there's enough data in the database, export the json data and import it via `mongoimport` into ToroDB. Now look at the generated tables (even better, use the `createPathViews` ToroDB command and look at the created views) and all your unstructured data will now be normalized and automatically structured for you by ToroDB! :) 


### If tables are created automatically, are there any use cases where large number of tables will be created? Will that impact performance? 

Although not frequent, this may happen. ToroDB will create different tables for documents with different "shapes", where a different shape may be a different set of attributes or different nested documents. However, even having a large number of tables is usually not a problem --and indeed, it can be beneficial. Most RDBMS handle very well databases with up to dozens or even hundreds of thousands of tables ([PostgreSQL has even been tested up to almost 2B tables][2]). And if data for different types of documents resides in different tables, it means your data is partitioned based on the document "shape" or "type", which may lead to much more efficient queries when searching for some attributes or combination of attributes in the query. 


### What about ToroDB's performance? 

Contrary to some popular beliefs, RDBMSs are not slow. Indeed, they can be quite fast. It's not hard, for instance, to achieve dozens or [hundreds of thousands of tps on RDBMSs like PostgreSQL](http://obartunov.livejournal.com/181981.html). The main problem is that benchmarks usually compare apples to oranges. Durability, for instance, is frequently reduced or suppressed in most NoSQL benchmarks, while it significantly impacts performance. The same goes on with replication. Take for instance a typical MongoDB benchmark, add journaling and replication (which you will very likely have turned on in a production environment), and your numbers will drop by an order of magnitude (160K tps vs 32K tps, 50% reads + 50% writes: http://obartunov.livejournal.com/181981.html). 

ToroDB is mostly limited in performance by the underlying database backend, and performance is usually on par with MongoDB's when journaling is used. There are certain known issues with the current implementation of the memory back-pressure algorithm that significantly affect performance for certain scenarios (such as mongoimport). This will be fixed for the final v0.40 release. 

Performance is a great priority for us. ToroDB will soon have support for the [YCSB][3] and [iibench-mongodb][4] benchmarks. 


### What databases does ToroDB support as backends? Are there any plans to support other backends? 

Currently, ToroDB supports PostgreSQL as a backend. However, design and code have always kept in mind the possibility of supporting other backends. So it's technically possible and it will happen. Stay tuned! 


### What MongoDB features are currently not supported in ToroDB? 

While ToroDB aims for almost 100% MongoDB compatibility, there are some features currently unimplemented. Most notably: sharding, aggregation pipelines (but you may better use SQL queries for significantly better performance and easy-of-use), geo and text functions, and several MongoDB commands. Support for these will be continuously improved in future versions. Current compatibility level is aimed at 3.0. Also ToroDB is currently in the process of adding support for running MongoDB's full test suite on ToroDB, hence verifying compatibility and functionality in the same way as MongoDB does. 

Have a look at [Supported MongoDB commands](Supported-MongoDB-commands) to understand which commands are currently supported, and to what degree. Basic CRUD and administration commands and indexing are supported, which should be enough for a wide range of applications. More support will be added in next versions.


### What are unique ToroDB features?

There are some features, and more to come, that ToroDB implements but MongoDB lacks, like: 

- **Snapshot isolated reads**. Every query, every cursor returned in ToroDB provides a consistent view of the database (internally, it uses REPEATABLE READ or higher isolation levels). In MongoDB queries run in read uncommitted mode, which means you may get dirty reads (reads with data that was inserted in the middle of your query, having the same document returned twice, etc). 

- **Transactional batch operations**. MongoDB's insert, update and delete messages support batch modes, but none of them are atomic: some of the operations on the documents may fail, while others succeed. On ToroDB every operation works as a single, atomic unit: either it fully works or it rollbacks the operation. Unsurprisingly, ToroDB uses RDBMSs' transactions to achieve this behavior. This happens automatically: there's no need for the user to request atomic support. MongoDB's legacy insert mode with the _ordered_ flag is not currently supported, ToroDB will still do all inserts in one single transaction and will fail all operation if one operation fail. 

- **Native SQL support**. While you can use MongoDB's API for reads and writes, nothing prevents you --and you're indeed encouraged!-- to connect directly to the underlying database and issue read queries in pure SQL. Leverage all the power of SQL for querying your MongoDB data! ToroDB also adds a new command, _sql-select_ (use db.collection.runCommand({..}) to execute it), to issue direct SQL queries to the database via the MongoDB API without requiring a direct connection to the database. 

- **No "Enterprise" version**. ToroDB is fully open-source. 

- **Use all the SQL tools ecosystem to access your data**. There's no need for special connectors or ETLs to have your data accessed from your usual BI, reporting or data visualization tools that you have in the SQL world. Just direct them to the underlying RDBMS database and you're good to go. 

- **No "sampling" is required to estimate what data is in your database**. Most MongoDB data exploration/visualization tools (including MongoDB's proprietary Compass tool) need to sample the database to find out which data is in it. Of course, this means the results are, at best, approximate. ToroDB knows exactly at any time (looking at the [_structure_ and  _root_ tables](How-ToroDB-stores-json-documents-internally)) how many and of which type documents are. 

- **32 bit support**. MongoDB is severely limited in 32 bits (2GB maximum database size, no Wired Tiger support) and it's officially deprecated since 3.2. ToroDB is perfectly supported in 32 bits and will also run well in low-memory environments. 


### How does ToroDB map databases, collections and data to the relational database? 

A MongoDB database will be mapped to a relational database. A collection will be mapped to a schema, with some metadata tables and one or more data tables. Data is mapped into tables following [ToroDB's mapping algorithm](How-ToroDB-stores-json-documents-internally). Currently, ToroDB supports only one given database, but this will be changed in the future. 


### How do I optimally configure PostgreSQL for ToroDB? 

As per ToroDB, there are no special configuration parameters required. So it really depends on your hardware characteristics, workload, network architecture and so on. Usual PostgreSQL configuration recommendations apply. There are hundreds of places on the Internet that discuss how to do this. You may start from [Tuning Your PostgreSQL Server][5] if you need some help. 

Here are some recommendations though: 

- As with any other Postgres configuration, don't forget to tune the "ususal suspects" such as _shared_buffers_ and _checkpoint_segments_ (or _max_wal_size_ if on 9.5). 

- Be aware of the memory allocated for PostgreSQL and the JVM if they are both co-located. If this is the case, you may probably want to allocate _shared_buffers_ as you usually do, but reduce _effective_cache_size_ by at least the maximum amount of heap allocated by the JVM (-Xmx). 

- Consider setting [_synchronous_commit_][6] to off if you can tolerate some potential data loss. This will not corrupt your data in any way, and may improve performance. It is similar to MongoDB's behavior, where you may get writes acknowledged that may be lost if the server crashes during a small time window after the write happened. Please review _wal_writer_delay_ if setting _synchronous_commit_ to off to control the risk of potential data loss. 

- Make sure that ToroDB's configuration parameters generic.connectionPoolSize and generic.reservedReadPoolSize do not add up to more than _max_connections_. 

- Use data checksums for your PostgreSQL cluster if you want checksum validation at rest. 


### How should I architect a system with ToroDB? Should ToroDB and the database be co-located or not? 

It really depends on your architecture and needs, specially your security and networking requirements. ToroDB may be co-located or not with the database. From a performance perspective, it will achieve better performance if both are on the same host. However, it may be more convenient to deploy ToroDB on a Java dedicated server, while having the backend run as it usually does. 

Think of ToroDB and the backend database, both elements together, as a logically equivalent unit to MongoDB. However, in certain scenarios, like a sharded cluster, you may share --if you want-- the backend. On sharded clusters, if you have ToroDB nodes as secondaries of several replica sets in different shards, you may either let each ToroDB instance have its own backend, or have the backend shared across all ToroDB instances. The latter approach, if the backend database that you set up is able to cope with the write load, is very convenient. The choice is yours! 


### What are the advantages of using ToroDB as a BI Connector? 

Good news is that ToroDB *does not* require a BI Connector. ToroDB, using a RDBMS as a backend, already supports any BI connector, as they work with SQL databases. No add-ons, no transformations required. ToroDB is BI native: 

- You don't require an add-on or a proprietary license to connect to your BI tools. Just point them to ToroDB's relational backend. 

- No need to specify your data's schema. It sounds weird that a NoSQL database requires a schema definition to connect to BI tools. MongoDB requires this, it even has a [tool][7] to scan your database and "infer" the --current, may change in the future-- “schema” of your data. ToroDB automatically inferred the schema of every document inserted for you, and mapped the document to a relational structure, so you don't need to perform this extra step. 

- No need to use an intermediary to somehow "transform" from NoSQL to relational. [MongoDB's BI connector is powered by PostgreSQL][8] ^_^ to perform this step. Why not rather use ToroDB, which is PostgreSQL native? :) 


### What is ToroDB's license? 

ToroDB is licensed under the GNU Affero General Public License v3 ([AGPLv3][9]). This means that ToroDB is *free software*, and you may freely use it, run it, modify and inspect it, as long as you comply with the terms of the license. As a non authoritative summary, this basically means that: 

- ToroDB is provided free of charge. Just download and use it. 
- If you make a derived version of ToroDB, or integrate ToroDB with other software, all of it must also be licensed under the AGPLv3 or a compatible license. This implies that users of your software will also have the same rights as ToroDB users, including access to ToroDB's source code. Copyright must also be preserved. 

- If you offer ToroDB or a derived work as a hosted service (like a DbaaS --Database as a Service--), your users are also bound by this license and the rights granted by the license also apply to them. 

If you want to create a derived work or integrate ToroDB or parts of it into proprietary software, or do not want to be bound by the terms of the AGPLv3, please contact us at torodb _at_ torodb _dot_ com. 


### What is MongoWP and how is it related to ToroDB? 

MongoWP (Mongo Wire Protocol) is a component layer of ToroDB. However, it is being developed independently of ToroDB, and it is available at a [separate Github repository][10]. MongoWP provides an abstraction layer for any Java-based software that would want to behave as a MongoDB server. It implements the MongoDB wire protocol and abstracts mongowp users from it. Just implement mongowp's API and start coding your own MongoDB server! It may also be the basis for other MongoDB-protocol related software such as clients (there's some basic client support in mongowp), proxies, query routers, etc. 

MongoWP is based on [Netty][11], a great asynchronous network I/O framework for the JVM. Netty is based on the event-based architecture, which does allocate a small number of threads for incoming connections, rather than a thread-per-connection, resulting in a really fast request dispatcher. 


### What other open source components does ToroDB use?

- [PostgreSQL][12]. The most advanced open source database.

- [Netty][11], used by MongoWP. The great asynchronous network I/O framework for the JVM.

- [jOOQ][13]. jOOQ generates Java code from your database and lets you build type safe SQL queries through its fluent API.

- [HikariCP][14]. The fastest Java connection pooler.

There are also many other Java libraries used by ToroDB like [ThreeTen](http://www.threeten.org/), [Guava](https://github.com/google/guava), [Guice](https://github.com/google/guice), [Findbugs](http://findbugs.sourceforge.net/), [jCommander](http://jcommander.org/), [Jackson](http://wiki.fasterxml.com/JacksonHome) and some others. We also use [Travis](https://travis-ci.org/) for CI tests.

ToroDB has the deepest gratitude to all the above projects, that are great components, and every other bit of open source that directly or indirectly helps building or running ToroDB.


### How can I contribute to ToroDB? 

See [CONTRIBUTING][15] 

[1]: https://github.com/torodb/torodb/issues/new
[2]: https://www.pgcon.org/2013/schedule/events/595.en.html
[3]: https://github.com/brianfrankcooper/YCSB
[4]: https://github.com/tmcallaghan/iibench-mongodb
[5]: https://wiki.postgresql.org/wiki/Tuning_Your_PostgreSQL_Server
[6]: http://www.postgresql.org/docs/9.4/static/runtime-config-wal.html
[7]: https://docs.mongodb.org/manual/reference/program/mongodrdl/#bin.mongodrdl
[8]: https://www.linkedin.com/pulse/mongodb-32-now-powered-postgresql-john-de-goes
[9]: https://www.gnu.org/licenses/agpl-3.0.html
[10]: https://github.com/8kdata/mongowp
[11]: http://netty.io/
[12]: http://www.postgresql.org/
[13]: http://www.jooq.org/
[14]: http://brettwooldridge.github.io/HikariCP/
[15]: https://github.com/torodb/torodb/blob/master/CONTRIBUTING.md
