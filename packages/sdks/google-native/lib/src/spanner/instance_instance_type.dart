import 'package:pulumi/pulumi.dart' as pulumi;

/// The `InstanceType` of the current instance.
enum InstanceInstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instanceTypeUnspecified("INSTANCE_TYPE_UNSPECIFIED"),
  provisioned("PROVISIONED"),
  freeInstance("FREE_INSTANCE");

  static InstanceInstanceType fromValue(String value) => switch (value) {
    "INSTANCE_TYPE_UNSPECIFIED" => .instanceTypeUnspecified,
    "PROVISIONED" => .provisioned,
    "FREE_INSTANCE" => .freeInstance,
    _ => throw ArgumentError('Unknown InstanceInstanceType value: $value'),
  };
}
