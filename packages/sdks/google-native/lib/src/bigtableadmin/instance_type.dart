import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the instance. Defaults to `PRODUCTION`.
enum InstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  production("PRODUCTION"),
  development("DEVELOPMENT");

  static InstanceType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "PRODUCTION" => .production,
    "DEVELOPMENT" => .development,
    _ => throw ArgumentError('Unknown InstanceType value: $value'),
  };
}
