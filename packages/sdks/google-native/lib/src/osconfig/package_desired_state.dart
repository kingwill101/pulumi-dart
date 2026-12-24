import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired_state the agent should maintain for this package. The default is to ensure the package is installed.
enum PackageDesiredState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  desiredStateUnspecified("DESIRED_STATE_UNSPECIFIED"),
  installed("INSTALLED"),
  updated("UPDATED"),
  removed("REMOVED");

  static PackageDesiredState fromValue(String value) => switch (value) {
    "DESIRED_STATE_UNSPECIFIED" => .desiredStateUnspecified,
    "INSTALLED" => .installed,
    "UPDATED" => .updated,
    "REMOVED" => .removed,
    _ => throw ArgumentError('Unknown PackageDesiredState value: $value'),
  };
}
