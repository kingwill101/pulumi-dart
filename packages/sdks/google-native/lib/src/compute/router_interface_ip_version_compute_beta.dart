import 'package:pulumi/pulumi.dart' as pulumi;

/// IP version of this interface.
enum RouterInterfaceIpVersionComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4("IPV4"),
  ipv6("IPV6");

  static RouterInterfaceIpVersionComputeBeta fromValue(String value) =>
      switch (value) {
        "IPV4" => .ipv4,
        "IPV6" => .ipv6,
        _ => throw ArgumentError(
          'Unknown RouterInterfaceIpVersionComputeBeta value: $value',
        ),
      };
}
