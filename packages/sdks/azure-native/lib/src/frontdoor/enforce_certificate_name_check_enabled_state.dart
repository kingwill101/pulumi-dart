import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to enforce certificate name check on HTTPS requests to all backend pools. No effect on non-HTTPS requests.
enum EnforceCertificateNameCheckEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static EnforceCertificateNameCheckEnabledState fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown EnforceCertificateNameCheckEnabledState value: $value',
        ),
      };
}
