import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of the instance. Specified at creation time.
enum InstanceInstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instanceTypeUnspecified("INSTANCE_TYPE_UNSPECIFIED"),
  primary("PRIMARY"),
  readPool("READ_POOL"),
  secondary("SECONDARY");

  static InstanceInstanceType fromValue(String value) => switch (value) {
    "INSTANCE_TYPE_UNSPECIFIED" => .instanceTypeUnspecified,
    "PRIMARY" => .primary,
    "READ_POOL" => .readPool,
    "SECONDARY" => .secondary,
    _ => throw ArgumentError('Unknown InstanceInstanceType value: $value'),
  };
}
