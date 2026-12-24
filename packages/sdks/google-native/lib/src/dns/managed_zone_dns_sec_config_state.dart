import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether DNSSEC is enabled, and what mode it is in.
enum ManagedZoneDnsSecConfigState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  off("off"),
  on("on"),
  transfer("transfer");

  static ManagedZoneDnsSecConfigState fromValue(String value) =>
      switch (value) {
        "off" => .off,
        "on" => .on,
        "transfer" => .transfer,
        _ => throw ArgumentError(
          'Unknown ManagedZoneDnsSecConfigState value: $value',
        ),
      };
}
