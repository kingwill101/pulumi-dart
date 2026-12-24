import 'package:pulumi/pulumi.dart' as pulumi;

/// Forwarding path for this NameServerTarget. If unset or set to DEFAULT, Cloud DNS makes forwarding decisions based on IP address ranges; that is, RFC1918 addresses go to the VPC network, non-RFC1918 addresses go to the internet. When set to PRIVATE, Cloud DNS always sends queries through the VPC network for this target.
enum ManagedZoneForwardingConfigNameServerTargetForwardingPath(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  default_("default"),
  private("private");

  static ManagedZoneForwardingConfigNameServerTargetForwardingPath fromValue(
    String value,
  ) => switch (value) {
    "default" => .default_,
    "private" => .private,
    _ => throw ArgumentError(
      'Unknown ManagedZoneForwardingConfigNameServerTargetForwardingPath value: $value',
    ),
  };
}
