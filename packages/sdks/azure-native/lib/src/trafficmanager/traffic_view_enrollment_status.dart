import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether Traffic View is 'Enabled' or 'Disabled' for the Traffic Manager profile. Null, indicates 'Disabled'. Enabling this feature will increase the cost of the Traffic Manage profile.
enum TrafficViewEnrollmentStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static TrafficViewEnrollmentStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError(
      'Unknown TrafficViewEnrollmentStatus value: $value',
    ),
  };
}
