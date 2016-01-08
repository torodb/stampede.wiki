# Supported MongoDB Write Protocol Operations

| Operation                                                                                 |        Support        | Notes                                                     |
| :-----------------------------------------------------------------------------------------|:---------------------:|:----------------------------------------------------------|
| [op_update](https://docs.mongodb.org/manual/reference/mongodb-wire-protocol/#op-update)   |   Partial support     | Upsert is not supported. Some update operators may not be supported                |
| [op_insert](https://docs.mongodb.org/manual/reference/mongodb-wire-protocol/#op-insert)   |   Partial support     | continueOnError is ignored. Documents are inserted in a transacctional way (all or none)  |
| [op_getMore](https://docs.mongodb.org/manual/reference/mongodb-wire-protocol/#op-get-more)|   Supported           |                                                           |
| [op_delete](https://docs.mongodb.org/manual/reference/mongodb-wire-protocol/#op-delete)   |   Supported           |                                                           |
| [op_killCursors](https://docs.mongodb.org/manual/reference/mongodb-wire-protocol/#op-kill-cursors)   |   Supported|                                                           |
| [op_query](https://docs.mongodb.org/manual/reference/mongodb-wire-protocol/#op-query)     |   Partial support     | returnFieldsSelector and tailable cursors are not supported. OplogReplay, AwaitData, Exhaust and Partial are ignored |


# Supported MongoDB commands

## Aggregation Commands

| Command                                                                           |        Support        | Notes                                                     |
| :---------------------------------------------------------------------------------|:---------------------:|:----------------------------------------------------------|
| [aggregate](https://docs.mongodb.org/v3.0/reference/command/aggregate/)           |   Not supported       |                                                           |
| [count](https://docs.mongodb.org/v3.0/reference/command/count/)                   |   Partial support     | limit, skip and hint are ignored                          |
| [distinct](https://docs.mongodb.org/v3.0/reference/command/distinct)              |   Not supported       |                                                           |
| [group](https://docs.mongodb.org/v3.0/reference/command/group/)                   |   Not supported       |                                                           |
| [mapReduce](https://docs.mongodb.org/v3.0/reference/command/mapReduce/)           |   Not supported       |                                                           |

## Geospatial Commands
| Command                                                                           |        Support        | Notes                                                     |
| :---------------------------------------------------------------------------------|:---------------------:|:----------------------------------------------------------|
| [geoNear](https://docs.mongodb.org/v3.0/reference/command/geoNear/)               |   Not supported       |                                                           |
| [geoSearch](https://docs.mongodb.org/v3.0/reference/command/geoSearch/)           |   Not supported       |                                                           |
| [geoWalk](https://docs.mongodb.org/v3.0/reference/command/geoWalk)                |   Not supported       |                                                           |

## Query and Write Operation Commands
| Command                                                                           |        Support        | Notes                                                                                                                                                         |
| :---------------------------------------------------------------------------------|:---------------------:|:--------------------------------------------------------------------------------------------------------------------------------------------------------------|
| [insert](https://docs.mongodb.org/v3.0/reference/command/insert/)                 |   Partial             | Ordered is ignored. Documents are inserted in a transacctional way (all or none). WriteConcern is also ignored and treated as j:1, w:0                        |
| [update](https://docs.mongodb.org/v3.0/reference/command/update/)                 |   Partial             | Ordered is ignored. Updates are executed in a transactional way (all or none). Write concer is also ignored an treated as j:1, w:0. Upsert is not supported   |
| [delete](https://docs.mongodb.org/v3.0/reference/command/delete/)                 |   Partial             | Ordered is ignored. Documents are deleted in a transacctional way (all or none). WriteConcern is also ignored and treated as j:1, w:0                         | 
| [findAndModify](https://docs.mongodb.org/v3.0/reference/command/findAndModify/)   |   Not supported       |                                                                                                                                                               |
| [getLastError](https://docs.mongodb.org/v3.0/reference/command/getLastError/)     |   Supported           | Some statements that fail on MongoDB may not fail on ToroDB and backwards                                                                                     |
| [getPrevError](https://docs.mongodb.org/v3.0/reference/command/getPrevError/)     |   Not supported       |                                                                                                                                                               |
| [resetError](https://docs.mongodb.org/v3.0/reference/command/resetError/)         |   Not supported       |                                                                                                                                                               |
| [eval](https://docs.mongodb.org/v3.0/reference/command/eval/)                     |   Not supported       |                                                                                                                                                               |
| [parallelCollectionScan](https://docs.mongodb.org/v3.0/reference/command/parallelCollectionScan/) | Not Supported | |

## Query Plan Cache Commands

| Command                                                                                               |        Support        | Notes |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:------|
| [planCacheListFilters](https://docs.mongodb.org/v3.0/reference/command/planCacheListFilters/)         |   Not supported       |       |
| [planCacheSetFilter](https://docs.mongodb.org/v3.0/reference/command/planCacheSetFilter/)             |   Not supported       |       |
| [planCacheClearFilters](https://docs.mongodb.org/v3.0/reference/command/planCacheClearFilters/)       |   Not supported       |       |
| [planCacheListQueryShapes](https://docs.mongodb.org/v3.0/reference/command/planCacheListQueryShapes/) |   Not supported       |       |
| [planCacheListPlans](https://docs.mongodb.org/v3.0/reference/command/planCacheListPlans/)             |   Not supported       |       |
| [planCacheClear](https://docs.mongodb.org/v3.0/reference/command/planCacheClear/)                     |   Not supported       |       |

## Authentication Commands

| Command                                                                                   |        Support        | Notes                         |
| :-----------------------------------------------------------------------------------------|:---------------------:|:------------------------------|
| [logout](https://docs.mongodb.org/v3.0/reference/command/logout/)                         |   Not supported       |                               |
| [authenticate](https://docs.mongodb.org/v3.0/reference/command/authenticate/)             |   Not supported       |                               |
| [copydbgetnonce](https://docs.mongodb.org/v3.0/reference/command/copydbgetnonce/)         |   Not supported       |                               |
| [getnonce](https://docs.mongodb.org/v3.0/reference/command/getnonce/)                     |   Mocked              | A mocked value is returned    |
| [authSchemaUpgrade](https://docs.mongodb.org/v3.0/reference/command/authSchemaUpgrade/)   |   Not supported       |                               |

## User Management Commands

| Command                                                                                               |        Support        | Notes                         |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:------------------------------|
| [createUser](https://docs.mongodb.org/v3.0/reference/command/createUser/)                             |   Not supported       |                               |
| [updateUser](https://docs.mongodb.org/v3.0/reference/command/updateUser/)                             |   Not supported       |                               |
| [dropUser](https://docs.mongodb.org/v3.0/reference/command/dropUser/)                                 |   Not supported       |                               |
| [dropAllUsersFromDatabase](https://docs.mongodb.org/v3.0/reference/command/dropAllUsersFromDatabase/) |   Not supported       |                               |
| [grantRolesToUser](https://docs.mongodb.org/v3.0/reference/command/grantRolesToUser/)                 |   Not supported       |                               |
| [revokeRolesFromUser](https://docs.mongodb.org/v3.0/reference/command/revokeRolesFromUser/)           |   Not supported       |                               |
| [usersInfo](https://docs.mongodb.org/v3.0/reference/command/usersInfo/)                               |   Not supported       |                               |

## Role Management Commands

| Command                                                                                               |        Support        | Notes                         |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:------------------------------|
| [createRole](https://docs.mongodb.org/v3.0/reference/command/createRole/)                             |   Not supported       |                               |
| [updateRole](https://docs.mongodb.org/v3.0/reference/command/updateRole/)                             |   Not supported       |                               |
| [dropRole](https://docs.mongodb.org/v3.0/reference/command/dropRole/)                                 |   Not supported       |                               |
| [dropAllRolesFromDatabase](https://docs.mongodb.org/v3.0/reference/command/dropAllRolesFromDatabase/) |   Not supported       |                               |
| [grantPrivilegesToRole](https://docs.mongodb.org/v3.0/reference/command/grantPrivilegesToRole/)       |   Not supported       |                               |
| [revokePrivilegesFromRole](https://docs.mongodb.org/v3.0/reference/command/revokePrivilegesFromRole/) |   Not supported       |                               |
| [grantRolesToRole](https://docs.mongodb.org/v3.0/reference/command/grantRolesToRole/)                 |   Not supported       |                               |
| [revokeRolesFromRole](https://docs.mongodb.org/v3.0/reference/command/revokeRolesFromRole/)           |   Not supported       |                               |
| [rolesInfo](https://docs.mongodb.org/v3.0/reference/command/rolesInfo/)                               |   Not supported       |                               |
| [invalidateUserCache](https://docs.mongodb.org/v3.0/reference/command/invalidateUserCache/)           |   Not supported       |                               |


## Replication Commands

| Command                                                                                               |        Support        | Notes                                 |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:--------------------------------------|
| [replSerFreeze](https://docs.mongodb.org/v3.0/reference/command/replSerFreeze/)                       |   Not supported       | Should be implemented on 0.40-final   |
| [replSetGetStatus](https://docs.mongodb.org/v3.0/reference/command/replSetGetStatus/)                 |   Not supported       | Should be implemented on 0.40-final   |
| [replSetInitiate](https://docs.mongodb.org/v3.0/reference/command/replSetInitiate/)                   |   Not supported       | Should be implemented on 0.40-final   |
| [replSetMaintenance](https://docs.mongodb.org/v3.0/reference/command/replSetMaintenance/)             |   Not supported       | Should be implemented on 0.40-final   |
| [replSetReconfig](https://docs.mongodb.org/v3.0/reference/command/replSetReconfig/)                   |   Not supported       | Should be implemented on 0.40-final   |
| [replSetStepDown](https://docs.mongodb.org/v3.0/reference/command/replSetStepDown/)                   |   Not supported       | Should be implemented on 0.40-final   |
| [replSetSyncFrom](https://docs.mongodb.org/v3.0/reference/command/replSetSyncFrom/)                   |   Not supported       | Should be implemented on 0.40-final   |
| [resync](https://docs.mongodb.org/v3.0/reference/command/resync/)                                     |   Not supported       | Should be implemented on 0.40-final   |
| [applyOps](https://docs.mongodb.org/v3.0/reference/command/applyOps/)                                 |   Not supported       | Should be implemented on 0.40-final   |
| [isMaster](https://docs.mongodb.org/v3.0/reference/command/isMaster/)                                 |   Mocked              | Should be implemented on 0.40-final   |
| [replSetGetConfig](https://docs.mongodb.org/v3.0/reference/command/replSetGetConfig/)                 |   Not supported       | Should be implemented on 0.40-final   |


## Sharding Commands

| Command                                                                                               |        Support        | Notes                         |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:------------------------------|
| [flushRouterConfig](https://docs.mongodb.org/v3.0/reference/command/flushRouterConfig/)               |   Not supported       |                               |
| [addShard](https://docs.mongodb.org/v3.0/reference/command/addShard/)                                 |   Not supported       |                               |
| [cleanupOrphaned](https://docs.mongodb.org/v3.0/reference/command/cleanupOrphaned/)                   |   Not supported       |                               |
| [checkShardingIndex](https://docs.mongodb.org/v3.0/reference/command/checkShardingIndex/)             |   Not supported       |                               |
| [enableSharding](https://docs.mongodb.org/v3.0/reference/command/enableSharding/)                     |   Not supported       |                               |
| [listShards](https://docs.mongodb.org/v3.0/reference/command/listShards/)                             |   Not supported       |                               |
| [removeShard](https://docs.mongodb.org/v3.0/reference/command/removeShard/)                           |   Not supported       |                               |
| [getShardMap](https://docs.mongodb.org/v3.0/reference/command/getShardMap/)                           |   Not supported       |                               |
| [getShardVersion](https://docs.mongodb.org/v3.0/reference/command/getShardVersion/)                   |   Not supported       |                               |
| [setShardVersion](https://docs.mongodb.org/v3.0/reference/command/setShardVersion/)                   |   Not supported       |                               |
| [shardCollection](https://docs.mongodb.org/v3.0/reference/command/shardCollection/)                   |   Not supported       |                               |
| [shardingState](https://docs.mongodb.org/v3.0/reference/command/shardingState/)                       |   Not supported       |                               |
| [unsetSharding](https://docs.mongodb.org/v3.0/reference/command/unsetSharding/)                       |   Not supported       |                               |
| [split](https://docs.mongodb.org/v3.0/reference/command/split/)                                       |   Not supported       |                               |
| [splitChunk](https://docs.mongodb.org/v3.0/reference/command/splitChunk/)                             |   Not supported       |                               |
| [splitVector](https://docs.mongodb.org/v3.0/reference/command/splitVector/)                           |   Not supported       |                               |
| [medianKey](https://docs.mongodb.org/v3.0/reference/command/medianKey/)                               |   Not supported       |                               |
| [moveChunk](https://docs.mongodb.org/v3.0/reference/command/moveChunk/)                               |   Not supported       |                               |
| [movePrimary](https://docs.mongodb.org/v3.0/reference/command/movePrimary/)                           |   Not supported       |                               |
| [isdbgrid](https://docs.mongodb.org/v3.0/reference/command/isdbgrid/)                                 |   Not supported       |                               |


## Instance Administration Commands

| Command                                                                                               |        Support        | Notes                             |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:----------------------------------|
| [renameCollection](https://docs.mongodb.org/v3.0/reference/command/renameCollection/)                 |   Not supported       |                                   |
| [copydb](https://docs.mongodb.org/v3.0/reference/command/copydb/)                                     |   Not supported       |                                   |
| [dropDatabase](https://docs.mongodb.org/v3.0/reference/command/dropDatabase/)                         |   Not supported       | Only one database is supported on ToroDB  |
| [listCollections](https://docs.mongodb.org/v3.0/reference/command/listCollections/)                   |   Supported           | Some options do not have sense on ToroDB. Some new options can be added. Any query can be provided as filter  |
| [drop](https://docs.mongodb.org/v3.0/reference/command/drop/)                                         |   Supported           | Unlike MongoDB, ToroDB drop command doesn't need to lock the whole database                                   |
| [create](https://docs.mongodb.org/v3.0/reference/command/create/)                                     |   Partial             | Capped collections are not supported. autoIndexId and some other parameters are ignored                       |
| [clone](https://docs.mongodb.org/v3.0/reference/command/clone/)                                       |   Not supported       |                                   |
| [cloneCollection](https://docs.mongodb.org/v3.0/reference/command/cloneCollection/)                   |   Not supported       |                                   |
| [cloneCollectionAsCapped](https://docs.mongodb.org/v3.0/reference/command/cloneCollectionAsCapped/)   |   Not supported       |                                   |
| [convertToCapped](https://docs.mongodb.org/v3.0/reference/command/convertToCapped/)                   |   Not supported       |                                   |
| [filemd5](https://docs.mongodb.org/v3.0/reference/command/filemd5/)                                   |   Not supported       |                                   |
| [createIndexes](https://docs.mongodb.org/v3.0/reference/command/createIndexes/)                       |   Partial             | Unique and sparse options are ignored (all indexes are sparsed and not unique). All other options will make the command fail  |
| [listIndexes](https://docs.mongodb.org/v3.0/reference/command/listIndexes/)                           |   Supported           | All indexes are returned on a single batch (no cursor is open)    |
| [dropIndexes](https://docs.mongodb.org/v3.0/reference/command/dropIndexes/)                           |   Partial             | Wildcard "*" is not supported (the command will fail if that value is recived). Unlike MongoDB, ToroDB dropIndexes doesn't need to lock the whole database    |
| [fsync](https://docs.mongodb.org/v3.0/reference/command/fsync/)                                       |   Not supported       |                                   |
| [clean](https://docs.mongodb.org/v3.0/reference/command/clean/)                                       |   Not supported       |                                   |
| [connPoolSync](https://docs.mongodb.org/v3.0/reference/command/connPoolSync/)                         |   Not supported       |                                   |
| [connectionStatus](https://docs.mongodb.org/v3.0/reference/command/connectionStatus/)                 |   Not supported       |                                   |
| [compact](https://docs.mongodb.org/v3.0/reference/command/compact/)                                   |   Not supported       |                                   |
| [collMod](https://docs.mongodb.org/v3.0/reference/command/reIndex/)                                   |   Not supported       |                                   |
| [reIndex](https://docs.mongodb.org/v3.0/reference/command/collMod/)                                   |   Not supported       |                                   |
| [setParameter](https://docs.mongodb.org/v3.0/reference/command/setParameter/)                         |   Not supported       |                                   |
| [getParameter](https://docs.mongodb.org/v3.0/reference/command/getParameter/)                         |   Not supported       |                                   |
| [repairDatabase](https://docs.mongodb.org/v3.0/reference/command/repairDatabase/)                     |   Not supported       |                                   |
| [repairCursor](https://docs.mongodb.org/v3.0/reference/command/repairCursor/)                         |   Not supported       |                                   |
| [touch](https://docs.mongodb.org/v3.0/reference/command/touch/)                                       |   Not supported       |                                   |
| [shutdown](https://docs.mongodb.org/v3.0/reference/command/shutdown/)                                 |   Not supported       |                                   |
| [logRotate](https://docs.mongodb.org/v3.0/reference/command/logRotate/)                               |   Not supported       |                                   |


## Diagnostic Commands

| Command                                                                                               |        Support        | Notes                             |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:----------------------------------|
| [explain](https://docs.mongodb.org/v3.0/reference/command/explain/)                                   |   Not supported       |                                   |
| [listDatabases](https://docs.mongodb.org/v3.0/reference/command/listDatabases/)                       |   Supported           | Only one database is supported on ToroDB. totalSizeMb is not returned. empty is mocked and almost always returns false. sizeOnDisk may not be comparable with MongoDB results |
| [dbHash](https://docs.mongodb.org/v3.0/reference/command/dbHash/)                                     |   Not supported       |                                   |
| [listCommands](https://docs.mongodb.org/v3.0/reference/command/listCommands/)                         |   Not supported       |                                   |
| [availableQueryOptions](https://docs.mongodb.org/v3.0/reference/command/availableQueryOptions/)       |   Not supported       |                                   |
| [buildInfo](https://docs.mongodb.org/v3.0/reference/command/buildInfo/)                               |   Supported           | ToroDB specific information is returned   |
| [collStats](https://docs.mongodb.org/v3.0/reference/command/collStats/)                               |   Not supported       | ToroDB specific information is returned   |
| [connPoolStats](https://docs.mongodb.org/v3.0/reference/command/connPoolStats/)                       |   Not supported       |                                   |
| [shardConnPoolStats](https://docs.mongodb.org/v3.0/reference/command/shardConnPoolStats/)             |   Not supported       |                                   |
| [dbStats](https://docs.mongodb.org/v3.0/reference/command/dbStats/)                                   |   Not supported       |                                   |
| [cursorInfo](https://docs.mongodb.org/v3.0/reference/command/cursorInfo/)                             |   Not supported       |                                   |
| [dataSize](https://docs.mongodb.org/v3.0/reference/command/dataSize/)                                 |   Not supported       |                                   |
| [diagLogging](https://docs.mongodb.org/v3.0/reference/command/diagLogging/)                           |   Not supported       |                                   |
| [getCmdLineOpts](https://docs.mongodb.org/v3.0/reference/command/getCmdLineOpts/)                     |   Not supported       |                                   |
| [netstat](https://docs.mongodb.org/v3.0/reference/command/netstat/)                                   |   Not supported       |                                   |
| [ping](https://docs.mongodb.org/v3.0/reference/command/ping/)                                         |   Supported           |                                   |
| [profile](https://docs.mongodb.org/v3.0/reference/command/profile/)                                   |   Not supported       |                                   |
| [validate](https://docs.mongodb.org/v3.0/reference/command/validate/)                                 |   Not supported       |                                   |
| [top](https://docs.mongodb.org/v3.0/reference/command/top/)                                           |   Not supported       |                                   |
| [whatsmyuri](https://docs.mongodb.org/v3.0/reference/command/whatsmyuri/)                             |   Supported           |                                   |
| [getLog](https://docs.mongodb.org/v3.0/reference/command/getLog/)                                     |   Not supported       |                                   |
| [hostInfo](https://docs.mongodb.org/v3.0/reference/command/hostInfo/)                                 |   Not supported       |                                   |
| [serverStatus](https://docs.mongodb.org/v3.0/reference/command/serverStatus/)                         |   Not supported       |                                   |
| [features](https://docs.mongodb.org/v3.0/reference/command/features/)                                 |   Not supported       |                                   |
| [isSelf](https://docs.mongodb.org/v3.0/reference/command/isSelf/)                                     |   Not supported       |                                   |


## Internal Commands

| Command                                                                                               |        Support        | Notes                             |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:----------------------------------|
| [handshake](https://docs.mongodb.org/v3.0/reference/command/handshake/)                               |   Not supported       | Should be implemented on 0.40-final   |
| [_recvChunkAbort](https://docs.mongodb.org/v3.0/reference/command/_recvChunkAbort/)                   |   Not supported       |                                   |
| [_recvChunkCommit](https://docs.mongodb.org/v3.0/reference/command/_recvChunkCommit/)                 |   Not supported       |                                   |
| [_recvChunkStart](https://docs.mongodb.org/v3.0/reference/command/_recvChunkStart/)                   |   Not supported       |                                   |
| [_recvChunkStatus](https://docs.mongodb.org/v3.0/reference/command/_recvChunkStatus/)                 |   Not supported       |                                   |
| [_replSetFresh](https://docs.mongodb.org/v3.0/reference/command/_replSetFresh/)                       |   Not supported       |                                   |
| [mapreduce.shardedfinish](https://docs.mongodb.org/v3.0/reference/command/mapreduce.shardedfinish/)   |   Not supported       |                                   |
| [_transferMods](https://docs.mongodb.org/v3.0/reference/command/_transferMods/)                       |   Not supported       |                                   |
| [replSetHeartbeat](https://docs.mongodb.org/v3.0/reference/command/replSetHeartbeat/)                 |   Not supported       | Should be implemented on 0.40-final   |
| [replSetGetRBID](https://docs.mongodb.org/v3.0/reference/command/replSetGetRBID/)                     |   Not supported       | Should be implemented on 0.40-final   |
| [_migrateClone](https://docs.mongodb.org/v3.0/reference/command/_migrateClone/)                       |   Not supported       |                                   |
| [replSetElect](https://docs.mongodb.org/v3.0/reference/command/replSetElect/)                         |   Not supported       | Should be implemented on 0.40-final   |
| [writeBacksQueued](https://docs.mongodb.org/v3.0/reference/command/writeBacksQueued/)                 |   Not supported       |                                   |
| [writebacklisten](https://docs.mongodb.org/v3.0/reference/command/writebacklisten/)                   |   Not supported       |                                   |


## Testing Commands

| Command                                                                                               |        Support        | Notes                             |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:----------------------------------|
| [testDistLockWithSkew](https://docs.mongodb.org/v3.0/reference/command/testDistLockWithSkew/)         |   Not supported       |                                   |
| [testDistLockWithSyncCluster](https://docs.mongodb.org/v3.0/reference/command/testDistLockWithSyncCluster/)                   |   Not supported       |                                   |
| [captrunc](https://docs.mongodb.org/v3.0/reference/command/captrunc/)                                 |   Not supported       |                                   |
| [emptycapped](https://docs.mongodb.org/v3.0/reference/command/emptycapped/)                           |   Not supported       |                                   |
| [godinsert](https://docs.mongodb.org/v3.0/reference/command/godinsert/)                               |   Not supported       |                                   |
| [_hashBSONElement](https://docs.mongodb.org/v3.0/reference/command/_hashBSONElement/)                 |   Not supported       |                                   |
| [journalLatencyTest](https://docs.mongodb.org/v3.0/reference/command/journalLatencyTest/)             |   Not supported       |                                   |
| [sleep](https://docs.mongodb.org/v3.0/reference/command/sleep/)                                       |   Not supported       |                                   |
| [replSetTest](https://docs.mongodb.org/v3.0/reference/command/replSetTest/)                           |   Not supported       |                                   |
| [forceerror](https://docs.mongodb.org/v3.0/reference/command/forceerror/)                             |   Not supported       |                                   |
| [skewClockCommand](https://docs.mongodb.org/v3.0/reference/command/skewClockCommand/)                 |   Not supported       |                                   |
| [configureFailPoint](https://docs.mongodb.org/v3.0/reference/command/configureFailPoint/)             |   Not supported       |                                   |

## Auditing Commands

| Command                                                                                               |        Support        | Notes                             |
| :-----------------------------------------------------------------------------------------------------|:---------------------:|:----------------------------------|
| [logApplicationMessage](https://docs.mongodb.org/v3.0/reference/command/logApplicationMessage/)       |   Not supported       |                                   |