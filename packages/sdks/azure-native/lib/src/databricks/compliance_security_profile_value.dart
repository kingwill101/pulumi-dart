import 'package:pulumi/pulumi.dart' as pulumi;

enum ComplianceSecurityProfileValue(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static ComplianceSecurityProfileValue fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown ComplianceSecurityProfileValue value: $value',
        ),
      };
}
