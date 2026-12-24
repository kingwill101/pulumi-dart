import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the provisioning model of the instance.
enum SchedulingProvisioningModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  spot("SPOT"),
  standard("STANDARD");

  static SchedulingProvisioningModel fromValue(String value) => switch (value) {
    "SPOT" => .spot,
    "STANDARD" => .standard,
    _ => throw ArgumentError(
      'Unknown SchedulingProvisioningModel value: $value',
    ),
  };
}
