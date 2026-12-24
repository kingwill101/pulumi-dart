import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies that the alert is sent to the account administrators.
enum SecurityAlertPolicyEmailAccountAdmins(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static SecurityAlertPolicyEmailAccountAdmins fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown SecurityAlertPolicyEmailAccountAdmins value: $value',
        ),
      };
}
