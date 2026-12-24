import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. A status for this configuration.
enum OrganizationDiscoveryConfigStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  statusUnspecified("STATUS_UNSPECIFIED"),
  running("RUNNING"),
  paused("PAUSED");

  static OrganizationDiscoveryConfigStatus fromValue(String value) =>
      switch (value) {
        "STATUS_UNSPECIFIED" => .statusUnspecified,
        "RUNNING" => .running,
        "PAUSED" => .paused,
        _ => throw ArgumentError(
          'Unknown OrganizationDiscoveryConfigStatus value: $value',
        ),
      };
}
