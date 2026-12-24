import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of address to reserve, either INTERNAL or EXTERNAL. If unspecified, defaults to EXTERNAL.
enum GlobalAddressAddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dnsForwarding("DNS_FORWARDING"),
  external("EXTERNAL"),
  internal("INTERNAL"),
  unspecifiedType("UNSPECIFIED_TYPE");

  static GlobalAddressAddressType fromValue(String value) => switch (value) {
    "DNS_FORWARDING" => .dnsForwarding,
    "EXTERNAL" => .external,
    "INTERNAL" => .internal,
    "UNSPECIFIED_TYPE" => .unspecifiedType,
    _ => throw ArgumentError('Unknown GlobalAddressAddressType value: $value'),
  };
}
