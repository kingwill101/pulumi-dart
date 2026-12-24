import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode to create a mongo cluster.
enum MongoClusterCreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valuePointInTimeRestore("PointInTimeRestore");

  static MongoClusterCreateMode fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "PointInTimeRestore" => .valuePointInTimeRestore,
    _ => throw ArgumentError('Unknown MongoClusterCreateMode value: $value'),
  };
}
