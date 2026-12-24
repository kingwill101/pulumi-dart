import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of the Address Group. Possible values are "IPv4" or "IPV6".
enum OrganizationAddressGroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  ipv4("IPV4"),
  ipv6("IPV6");

  static OrganizationAddressGroupType fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "IPV4" => .ipv4,
        "IPV6" => .ipv6,
        _ => throw ArgumentError(
          'Unknown OrganizationAddressGroupType value: $value',
        ),
      };
}
