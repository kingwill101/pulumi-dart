import 'package:pulumi/pulumi.dart' as pulumi;

/// Database create mode. PointInTimeRestore: Create a database by restoring a point in time backup of an existing database. sourceDatabaseId and restorePointInTime must be specified.
enum DatabaseCreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valuePointInTimeRestore("PointInTimeRestore");

  static DatabaseCreateMode fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "PointInTimeRestore" => .valuePointInTimeRestore,
    _ => throw ArgumentError('Unknown DatabaseCreateMode value: $value'),
  };
}
