import 'package:pulumi/pulumi.dart' as pulumi;

/// An enum of readable instance sizes, with each instance size mapping to a float value (e.g. InstanceSize.EXTRA_SMALL = scaling_factor(0.1))
enum ScalingConfigInstanceSizeMetastoreV1alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instanceSizeUnspecified("INSTANCE_SIZE_UNSPECIFIED"),
  extraSmall("EXTRA_SMALL"),
  small("SMALL"),
  medium("MEDIUM"),
  large("LARGE"),
  extraLarge("EXTRA_LARGE");

  static ScalingConfigInstanceSizeMetastoreV1alpha fromValue(String value) =>
      switch (value) {
        "INSTANCE_SIZE_UNSPECIFIED" => .instanceSizeUnspecified,
        "EXTRA_SMALL" => .extraSmall,
        "SMALL" => .small,
        "MEDIUM" => .medium,
        "LARGE" => .large,
        "EXTRA_LARGE" => .extraLarge,
        _ => throw ArgumentError(
          'Unknown ScalingConfigInstanceSizeMetastoreV1alpha value: $value',
        ),
      };
}
