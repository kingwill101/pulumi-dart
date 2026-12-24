import 'package:pulumi/pulumi.dart' as pulumi;

/// The allowed type DNS record types for this profile.
enum AllowedEndpointRecordType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  domainName("DomainName"),
  iPv4Address("IPv4Address"),
  iPv6Address("IPv6Address"),
  any("Any");

  static AllowedEndpointRecordType fromValue(String value) => switch (value) {
    "DomainName" => .domainName,
    "IPv4Address" => .iPv4Address,
    "IPv6Address" => .iPv6Address,
    "Any" => .any,
    _ => throw ArgumentError('Unknown AllowedEndpointRecordType value: $value'),
  };
}
