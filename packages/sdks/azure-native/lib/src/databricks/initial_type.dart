import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the initial type of the default catalog. Possible values (case-insensitive):  HiveMetastore, UnityCatalog
enum InitialType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hiveMetastore("HiveMetastore"),
  unityCatalog("UnityCatalog");

  static InitialType fromValue(String value) => switch (value) {
    "HiveMetastore" => .hiveMetastore,
    "UnityCatalog" => .unityCatalog,
    _ => throw ArgumentError('Unknown InitialType value: $value'),
  };
}
