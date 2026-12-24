import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode to create a mongo cluster.
enum CreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  pointInTimeRestore("PointInTimeRestore"),
  geoReplica("GeoReplica"),
  replica("Replica");

  static CreateMode fromValue(String value) => switch (value) {
    "Default" => .default_,
    "PointInTimeRestore" => .pointInTimeRestore,
    "GeoReplica" => .geoReplica,
    "Replica" => .replica,
    _ => throw ArgumentError('Unknown CreateMode value: $value'),
  };
}
