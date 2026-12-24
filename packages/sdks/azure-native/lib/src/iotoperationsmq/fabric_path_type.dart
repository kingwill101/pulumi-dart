import 'package:pulumi/pulumi.dart' as pulumi;

/// Fabric path type to use.
enum FabricPathType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  files("files"),
  tables("tables");

  static FabricPathType fromValue(String value) => switch (value) {
    "files" => .files,
    "tables" => .tables,
    _ => throw ArgumentError('Unknown FabricPathType value: $value'),
  };
}
