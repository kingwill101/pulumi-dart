import 'package:pulumi/pulumi.dart' as pulumi;

/// The endpoint type of this address, which should be VM or NETLB. This is used for deciding which type of endpoint this address can be used after the external IPv6 address reservation.
enum GlobalAddressIpv6EndpointTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  netlb("NETLB"),
  vm("VM");

  static GlobalAddressIpv6EndpointTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "NETLB" => .netlb,
        "VM" => .vm,
        _ => throw ArgumentError(
          'Unknown GlobalAddressIpv6EndpointTypeComputeBeta value: $value',
        ),
      };
}
