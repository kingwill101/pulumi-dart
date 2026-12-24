import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether DNSSEC is enabled, and what mode it is in.
enum ManagedZoneDnsSecConfigStateDnsV1beta2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  off("off"),
  on("on"),
  transfer("transfer");

  static ManagedZoneDnsSecConfigStateDnsV1beta2 fromValue(String value) =>
      switch (value) {
        "off" => .off,
        "on" => .on,
        "transfer" => .transfer,
        _ => throw ArgumentError(
          'Unknown ManagedZoneDnsSecConfigStateDnsV1beta2 value: $value',
        ),
      };
}
