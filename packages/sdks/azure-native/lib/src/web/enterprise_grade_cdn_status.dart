import 'package:pulumi/pulumi.dart' as pulumi;

/// State indicating the status of the enterprise grade CDN serving traffic to the static web app.
enum EnterpriseGradeCdnStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  enabling("Enabling"),
  disabled("Disabled"),
  disabling("Disabling");

  static EnterpriseGradeCdnStatus fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Enabling" => .enabling,
    "Disabled" => .disabled,
    "Disabling" => .disabling,
    _ => throw ArgumentError('Unknown EnterpriseGradeCdnStatus value: $value'),
  };
}
