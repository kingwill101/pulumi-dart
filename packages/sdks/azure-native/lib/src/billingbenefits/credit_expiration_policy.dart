import 'package:pulumi/pulumi.dart' as pulumi;

/// Expiration policy of the Credit
enum CreditExpirationPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  suspendBillingProfile("SuspendBillingProfile");

  static CreditExpirationPolicy fromValue(String value) => switch (value) {
    "None" => .none,
    "SuspendBillingProfile" => .suspendBillingProfile,
    _ => throw ArgumentError('Unknown CreditExpirationPolicy value: $value'),
  };
}
