import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Spark server.
enum SparkServerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sharkServer("SharkServer"),
  sharkServer2("SharkServer2"),
  sparkThriftServer("SparkThriftServer");

  static SparkServerType fromValue(String value) => switch (value) {
    "SharkServer" => .sharkServer,
    "SharkServer2" => .sharkServer2,
    "SparkThriftServer" => .sparkThriftServer,
    _ => throw ArgumentError('Unknown SparkServerType value: $value'),
  };
}
