import 'package:pulumi/pulumi.dart' as pulumi;

/// Plan accessibility
enum Accessibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valuePublic("Public"),
  valuePrivateTenantOnLevel("PrivateTenantOnLevel"),
  valuePrivateSubscriptionOnLevel("PrivateSubscriptionOnLevel");

  static Accessibility fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Public" => .valuePublic,
    "PrivateTenantOnLevel" => .valuePrivateTenantOnLevel,
    "PrivateSubscriptionOnLevel" => .valuePrivateSubscriptionOnLevel,
    _ => throw ArgumentError('Unknown Accessibility value: $value'),
  };
}
