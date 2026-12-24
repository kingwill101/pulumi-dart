import 'package:pulumi/pulumi.dart' as pulumi;

/// Unmasked IP address logging status
enum UnmaskedIpLoggingStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static UnmaskedIpLoggingStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown UnmaskedIpLoggingStatus value: $value'),
  };
}
