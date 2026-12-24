import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the entry. For details, see [`EntryType`](#entrytype).
enum EntryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  entryTypeUnspecified("ENTRY_TYPE_UNSPECIFIED"),
  table("TABLE"),
  model("MODEL"),
  dataStream("DATA_STREAM"),
  fileset("FILESET"),
  cluster("CLUSTER"),
  database("DATABASE"),
  dataSourceConnection("DATA_SOURCE_CONNECTION"),
  routine("ROUTINE"),
  lake("LAKE"),
  zone("ZONE"),
  service("SERVICE"),
  databaseSchema("DATABASE_SCHEMA"),
  dashboard("DASHBOARD"),
  explore("EXPLORE"),
  look("LOOK");

  static EntryType fromValue(String value) => switch (value) {
    "ENTRY_TYPE_UNSPECIFIED" => .entryTypeUnspecified,
    "TABLE" => .table,
    "MODEL" => .model,
    "DATA_STREAM" => .dataStream,
    "FILESET" => .fileset,
    "CLUSTER" => .cluster,
    "DATABASE" => .database,
    "DATA_SOURCE_CONNECTION" => .dataSourceConnection,
    "ROUTINE" => .routine,
    "LAKE" => .lake,
    "ZONE" => .zone,
    "SERVICE" => .service,
    "DATABASE_SCHEMA" => .databaseSchema,
    "DASHBOARD" => .dashboard,
    "EXPLORE" => .explore,
    "LOOK" => .look,
    _ => throw ArgumentError('Unknown EntryType value: $value'),
  };
}
