import 'package:pulumi/pulumi.dart' as pulumi;

/// Creation mode of a new server.
enum CreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  create("Create"),
  update("Update"),
  pointInTimeRestore("PointInTimeRestore"),
  geoRestore("GeoRestore"),
  replica("Replica"),
  reviveDropped("ReviveDropped");

  static CreateMode fromValue(String value) => switch (value) {
    "Default" => .default_,
    "Create" => .create,
    "Update" => .update,
    "PointInTimeRestore" => .pointInTimeRestore,
    "GeoRestore" => .geoRestore,
    "Replica" => .replica,
    "ReviveDropped" => .reviveDropped,
    _ => throw ArgumentError('Unknown CreateMode value: $value'),
  };
}
