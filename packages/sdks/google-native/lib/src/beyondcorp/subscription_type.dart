import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Type of subscription.
enum SubscriptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  trial("TRIAL"),
  paid("PAID"),
  allowlist("ALLOWLIST");

  static SubscriptionType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "TRIAL" => .trial,
    "PAID" => .paid,
    "ALLOWLIST" => .allowlist,
    _ => throw ArgumentError('Unknown SubscriptionType value: $value'),
  };
}
