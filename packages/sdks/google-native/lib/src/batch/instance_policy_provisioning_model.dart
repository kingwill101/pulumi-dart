import 'package:pulumi/pulumi.dart' as pulumi;

/// The provisioning model.
enum InstancePolicyProvisioningModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  provisioningModelUnspecified("PROVISIONING_MODEL_UNSPECIFIED"),
  standard("STANDARD"),
  spot("SPOT"),
  preemptible("PREEMPTIBLE");

  static InstancePolicyProvisioningModel fromValue(String value) =>
      switch (value) {
        "PROVISIONING_MODEL_UNSPECIFIED" => .provisioningModelUnspecified,
        "STANDARD" => .standard,
        "SPOT" => .spot,
        "PREEMPTIBLE" => .preemptible,
        _ => throw ArgumentError(
          'Unknown InstancePolicyProvisioningModel value: $value',
        ),
      };
}
