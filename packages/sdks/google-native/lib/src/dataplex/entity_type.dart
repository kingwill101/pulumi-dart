import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. The type of entity.
enum EntityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  table("TABLE"),
  fileset("FILESET");

  static EntityType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "TABLE" => .table,
    "FILESET" => .fileset,
    _ => throw ArgumentError('Unknown EntityType value: $value'),
  };
}
