import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode to create a new HorizonDB cluster.
enum CreateModeCluster(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  create("Create"),
  update("Update"),
  pointInTimeRestore("PointInTimeRestore");

  static CreateModeCluster fromValue(String value) => switch (value) {
    "Create" => .create,
    "Update" => .update,
    "PointInTimeRestore" => .pointInTimeRestore,
    _ => throw ArgumentError('Unknown CreateModeCluster value: $value'),
  };
}
