This guide provides information and instructions for installing and running ToroDB. This guide assumes knowledge of Linux/Unix system administration, database management systems, database administration, and structured query language (SQL).

## To install the ToroDB binaries on the host

1. Download or copy the distribution file to the machine that will host ToroDB.
2. Unzip the distribution file:

```sh
# unzip torodb.zip
```

## Description of ToroDB's storage techniques

Hierarchical key-value documents, such as JSON documents, may be considered to have a "type", where type is informally defined as an ordered set of the types of the values, per level of the document. ToroDB storage mechanism is based on the analysis of the document type.

When ToroDB stores a document, it first splits it into several subdocuments. A subdocument is a document level, i.e., a part of the document with no further nested documents in it. This in turn means that the subdocument is just a set of keys and values. Subdocuments are the basic unit of storage in ToroDB.

Each subdocument have a type, which is an ordered set of the types of the values of that subdocument.  This document type maps 1:1 to a database table definition, where key names also map 1:1 to table attributes (columns).

For every subdocument to be stored in ToroDB, the type of the subdocument is extracted and a cache lookup is performed to check if the table that matches that subdocument type exists. If it doesn't, it is created dynamically, before inserting the subdocument. This offers a substantial improvement over other document storage mechanisms, as it factors in all the common typing information of similar subdocuments and stores it only once, meaning that different subdocuments of the same type will be stored in the same table, avoiding to repeat the key names and value types per subdocument instance.

To reconstruct the document, apart from the subdocuments, a "structure" piece of information is required. This structure is a very simple JSON document that represents the levels of the document, the containers (arrays) and a value indicating the table where that level's data is stored. This structure is, in fact, the original document with all the scalar values replaced with pointers to the tables where the data is effectively stored. This structure is represented in ToroDB as a separate table, with a structure unique identifier and the structure itself (jsonb data type).

Structures are repeated across collections of documents. It is quite common that many documents share the exact same structure (including the same subdocument type for all their subdocuments) which means that, in effect, those documents are equal except for the values (the scalar values). Since they share the structure, ToroDB avoids storing it more than once and instead stores a relation (table) which associates the unique identifier of a document (an internal ToroDB's identifier) to the structure of that document.

## Example

Consider the following document:

```
{
    "name": "ToroDB",
    "data": {
        "a": 42, "b": "hello world!"
    },
    "nested": {
        "j": 42,
        "deeper": {
            "a": 21, "b": "hello"
        }
    }
}
```

This document will be split into the following subdocuments:

`{ "name": "ToroDB", "data": {}, "nested": {} }`

`{ "a": 42, "b": "hello world!"}`

`{ "j": 42, "deeper": {}}`

`{ "a": 21, "b": "hello"}`

Each subdocument has a type, such as (string, object, object) for the first subdocument, or (number, string) for the second and last one. In ToroDB, each subdocument maps to a table with columns of the same name as the keys in the subdocument and types of these columns:

```
demo.t_1
┌────────┬───────────────────┬───────────┐
│ Column │       Type        │ Modifiers │
├────────┼───────────────────┼───────────┤
│ did    │ integer           │           │
│ index  │ integer           │           │
│ a      │ double precision  │           │
│ b      │ character varying │           │
└────────┴───────────────────┴───────────┘
```

```
demo.t_3
┌────────┬──────────────────┬───────────┐
│ Column │       Type       │ Modifiers │
├────────┼──────────────────┼───────────┤
│ did    │ integer          │           │
│ index  │ integer          │           │
│ j      │ double precision │           │
└────────┴──────────────────┴───────────┘
```

```
demo.t_3
┌────────┬───────────────────┬───────────┐
│ Column │       Type        │ Modifiers │
├────────┼───────────────────┼───────────┤
│ did    │ integer           │           │
│ index  │ integer           │           │
│ _id    │ twelve_bytes      │           │
│ name   │ character varying │           │
└────────┴───────────────────┴───────────┘
```

Based on the above description, the first subdocument will be stored on table demo.t_3 (the extra "_id" key is inserted by Mongo's client), the second and fourth on table demo.t_1 and the third on table demo.t_2:

```
select * from demo.t_3
┌─────┬───────┬────────────────────────────┬────────┐
│ did │ index │            _id             │  name  │
├─────┼───────┼────────────────────────────┼────────┤
│   0 │     ¤ │ \x5451a07de7032d23a908576d │ ToroDB │
└─────┴───────┴────────────────────────────┴────────┘
```

```
select * from demo.t_1
┌─────┬───────┬────┬──────────────┐
│ did │ index │ a  │      b       │
├─────┼───────┼────┼──────────────┤
│   0 │     ¤ │ 42 │ hello world! │
│   0 │     1 │ 21 │ hello        │
└─────┴───────┴────┴──────────────┘
```

```
select * from demo.t_2
┌─────┬───────┬────┐
│ did │ index │ j  │
├─────┼───────┼────┤
│   0 │     ¤ │ 42 │
└─────┴───────┴────┘
```

To reconstruct the original document, the structure is needed, and it is basically the document structure and a "pointer" at each level to the table there the data is stored:

```
 select * from demo.structures
┌─────┬────────────────────────────────────────────────────────────────────────────┐
│ sid │                                 _structure                                 │
├─────┼────────────────────────────────────────────────────────────────────────────┤
│   0 │ {"t": 2, "data": {"t": 1}, "nested": {"t": 3, "deeper": {"i": 1, "t": 1}}} │
└─────┴────────────────────────────────────────────────────────────────────────────┘
```

It's easy to spot here which subdocument is stored in which table, and the nested levels of hierarchy in the document.

Finally, there is a root table that maps the structure (by the unique sid, or structure id) to the document (by the unique did or document id, which is used thoroughly across all the data tables, so that the data tables -subdocuments- always point to their root):

```
select * from demo.root;
┌─────┬─────┐
│ did │ sid │
├─────┼─────┤
│   0 │   0 │
└─────┴─────┘
```