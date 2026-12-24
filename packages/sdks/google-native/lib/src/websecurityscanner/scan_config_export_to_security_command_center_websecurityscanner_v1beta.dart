import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls export of scan configurations and results to Security Command Center.
enum ScanConfigExportToSecurityCommandCenterWebsecurityscannerV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  exportToSecurityCommandCenterUnspecified(
    "EXPORT_TO_SECURITY_COMMAND_CENTER_UNSPECIFIED",
  ),
  enabled("ENABLED"),
  disabled("DISABLED");

  static ScanConfigExportToSecurityCommandCenterWebsecurityscannerV1beta
  fromValue(String value) => switch (value) {
    "EXPORT_TO_SECURITY_COMMAND_CENTER_UNSPECIFIED" =>
      .exportToSecurityCommandCenterUnspecified,
    "ENABLED" => .enabled,
    "DISABLED" => .disabled,
    _ => throw ArgumentError(
      'Unknown ScanConfigExportToSecurityCommandCenterWebsecurityscannerV1beta value: $value',
    ),
  };
}
