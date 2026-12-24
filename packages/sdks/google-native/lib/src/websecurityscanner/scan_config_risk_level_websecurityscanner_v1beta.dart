import 'package:pulumi/pulumi.dart' as pulumi;

/// The risk level selected for the scan
enum ScanConfigRiskLevelWebsecurityscannerV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  riskLevelUnspecified("RISK_LEVEL_UNSPECIFIED"),
  normal("NORMAL"),
  low("LOW");

  static ScanConfigRiskLevelWebsecurityscannerV1beta fromValue(String value) =>
      switch (value) {
        "RISK_LEVEL_UNSPECIFIED" => .riskLevelUnspecified,
        "NORMAL" => .normal,
        "LOW" => .low,
        _ => throw ArgumentError(
          'Unknown ScanConfigRiskLevelWebsecurityscannerV1beta value: $value',
        ),
      };
}
