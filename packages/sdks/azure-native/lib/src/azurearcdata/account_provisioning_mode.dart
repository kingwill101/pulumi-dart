import 'package:pulumi/pulumi.dart' as pulumi;

/// The service account provisioning mode for this Active Directory connector.
enum AccountProvisioningMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAutomatic("automatic"),
  valueManual("manual");

  static AccountProvisioningMode fromValue(String value) => switch (value) {
    "automatic" => .valueAutomatic,
    "manual" => .valueManual,
    _ => throw ArgumentError('Unknown AccountProvisioningMode value: $value'),
  };
}
