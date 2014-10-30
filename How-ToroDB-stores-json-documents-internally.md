ToroDB is a document store, which stores JSON documents. Most document stores:

* have developed from scratch their own method for storing the JSON documents, and
* store documents in some form of binary serialization, one next to the other one.

ToroDB, on the contrary, leverages the power of relational databases such as PostgreSQL to store the documents into SQL tables, achieving high storage efficiency.

## Description of ToroDB's storage techniques

Hierarchical key-value documents, such as JSON documents, may be considered to have a "type", where type is informally defined as an ordered set of the types of the values, per level of the document. ToroDB storage mechanism is based on the analysis of the document type.

When ToroDB stores a document, it first splits it into several subdocuments. A subdocument is a document level, i.e., a part of the document with no further nested documents in it. This in turn means that the subdocument is just a set of keys and values. Subdocuments are the basic unit of storage in ToroDB.

Each subdocument have a type, which is an ordered set of the types of the values of that subdocument.  This document type maps 1:1 to a database table definition, where key names also map 1:1 to table attributes (columns).

For every subdocument to be stored in ToroDB, the type of the subdocument is extracted and a cache lookup is performed to check if the table that matches that subdocument type exists. If it doesn't, it is created dynamically, before inserting the subdocument. This offers a substantial improvement over other document storage mechanisms, as it factors in all the common typing information of similar subdocuments and stores it only once, meaning that different subdocuments of the same type will be stored in the same table, avoiding to repeat the key names and value types per subdocument instance.

To reconstruct the document, apart from the subdocuments, a "structure" piece of information is required. This structure is a very simple JSON document that represents the levels of the document, the containers (arrays) and a value indicating the table where that level's data is stored. This structure is, in fact, the original document with all the scalar values replaced with pointers to the tables where the data is effectively stored. This structure is represented in ToroDB as a separate table, with a structure unique identifier and the structure itself (jsonb data type).

Structures are repeated across collections of documents. It is quite common that many documents share the exact same structure (including the same subdocument type for all their subdocuments) which means that, in effect, those documents are equal except for the values (the scalar values). Since they share the structure, ToroDB avoids storing it more than once and instead stores a relation (table) which associates the unique identifier of a document (an internal ToroDB's identifier) to the structure of that document.




