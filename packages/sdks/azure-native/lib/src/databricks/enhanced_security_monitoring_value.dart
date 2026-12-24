import 'package:pulumi/pulumi.dart' as pulumi;

enum EnhancedSecurityMonitoringValue(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static EnhancedSecurityMonitoringValue fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown EnhancedSecurityMonitoringValue value: $value',
        ),
      };
}
