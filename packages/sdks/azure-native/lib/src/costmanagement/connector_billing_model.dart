import 'package:pulumi/pulumi.dart' as pulumi;

/// Connector billing model
enum ConnectorBillingModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrial("trial"),
  valueAutoUpgrade("autoUpgrade"),
  valuePremium("premium"),
  valueExpired("expired");

  static ConnectorBillingModel fromValue(String value) => switch (value) {
    "trial" => .valueTrial,
    "autoUpgrade" => .valueAutoUpgrade,
    "premium" => .valuePremium,
    "expired" => .valueExpired,
    _ => throw ArgumentError('Unknown ConnectorBillingModel value: $value'),
  };
}
