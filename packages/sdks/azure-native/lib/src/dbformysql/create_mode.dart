import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode to create a new server.
enum CreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valuePointInTimeRestore("PointInTimeRestore"),
  valueGeoRestore("GeoRestore"),
  valueReplica("Replica");

  static CreateMode fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "PointInTimeRestore" => .valuePointInTimeRestore,
    "GeoRestore" => .valueGeoRestore,
    "Replica" => .valueReplica,
    _ => throw ArgumentError('Unknown CreateMode value: $value'),
  };
}
