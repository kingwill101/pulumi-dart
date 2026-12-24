import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP version that will be used by this address. Valid options are IPV4 or IPV6.
enum GlobalAddressIpVersionComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4("IPV4"),
  ipv6("IPV6"),
  unspecifiedVersion("UNSPECIFIED_VERSION");

  static GlobalAddressIpVersionComputeBeta fromValue(String value) =>
      switch (value) {
        "IPV4" => .ipv4,
        "IPV6" => .ipv6,
        "UNSPECIFIED_VERSION" => .unspecifiedVersion,
        _ => throw ArgumentError(
          'Unknown GlobalAddressIpVersionComputeBeta value: $value',
        ),
      };
}
