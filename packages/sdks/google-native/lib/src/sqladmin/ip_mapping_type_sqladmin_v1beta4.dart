import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of this IP address. A `PRIMARY` address is a public address that can accept incoming connections. A `PRIVATE` address is a private address that can accept incoming connections. An `OUTGOING` address is the source address of connections originating from the instance, if supported.
enum IpMappingTypeSqladminV1beta4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlIpAddressTypeUnspecified("SQL_IP_ADDRESS_TYPE_UNSPECIFIED"),
  primary("PRIMARY"),
  outgoing("OUTGOING"),
  private("PRIVATE"),
  migrated1stGen("MIGRATED_1ST_GEN");

  static IpMappingTypeSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "SQL_IP_ADDRESS_TYPE_UNSPECIFIED" => .sqlIpAddressTypeUnspecified,
        "PRIMARY" => .primary,
        "OUTGOING" => .outgoing,
        "PRIVATE" => .private,
        "MIGRATED_1ST_GEN" => .migrated1stGen,
        _ => throw ArgumentError(
          'Unknown IpMappingTypeSqladminV1beta4 value: $value',
        ),
      };
}
