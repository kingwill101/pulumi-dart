import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The desired state the agent should maintain for this package.
enum OSPolicyResourcePackageResourceDesiredStateOsconfigV1alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  desiredStateUnspecified("DESIRED_STATE_UNSPECIFIED"),
  installed("INSTALLED"),
  removed("REMOVED");

  static OSPolicyResourcePackageResourceDesiredStateOsconfigV1alpha fromValue(
    String value,
  ) => switch (value) {
    "DESIRED_STATE_UNSPECIFIED" => .desiredStateUnspecified,
    "INSTALLED" => .installed,
    "REMOVED" => .removed,
    _ => throw ArgumentError(
      'Unknown OSPolicyResourcePackageResourceDesiredStateOsconfigV1alpha value: $value',
    ),
  };
}
