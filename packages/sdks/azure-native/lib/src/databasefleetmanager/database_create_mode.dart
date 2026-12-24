import 'package:pulumi/pulumi.dart' as pulumi;

/// Create mode. Available options: Default - Create a database. Copy - Copy the source database (source database name must be specified) PointInTimeRestore - Create a database by restoring source database from a point in time (source database name and restore from time must be specified)
enum DatabaseCreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  copy("Copy"),
  pointInTimeRestore("PointInTimeRestore");

  static DatabaseCreateMode fromValue(String value) => switch (value) {
    "Default" => .default_,
    "Copy" => .copy,
    "PointInTimeRestore" => .pointInTimeRestore,
    _ => throw ArgumentError('Unknown DatabaseCreateMode value: $value'),
  };
}
