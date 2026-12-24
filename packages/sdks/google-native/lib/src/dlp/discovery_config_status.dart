import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. A status for this configuration.
enum DiscoveryConfigStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  statusUnspecified("STATUS_UNSPECIFIED"),
  running("RUNNING"),
  paused("PAUSED");

  static DiscoveryConfigStatus fromValue(String value) => switch (value) {
    "STATUS_UNSPECIFIED" => .statusUnspecified,
    "RUNNING" => .running,
    "PAUSED" => .paused,
    _ => throw ArgumentError('Unknown DiscoveryConfigStatus value: $value'),
  };
}
