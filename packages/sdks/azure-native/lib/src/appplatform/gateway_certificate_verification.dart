import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to enable certificate verification or not
enum GatewayCertificateVerification(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static GatewayCertificateVerification fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown GatewayCertificateVerification value: $value',
        ),
      };
}
