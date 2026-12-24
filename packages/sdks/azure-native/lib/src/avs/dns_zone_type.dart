import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of DNS zone to use.
enum DnsZoneType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  public("Public"),
  private("Private");

  static DnsZoneType fromValue(String value) => switch (value) {
    "Public" => .public,
    "Private" => .private,
    _ => throw ArgumentError('Unknown DnsZoneType value: $value'),
  };
}
