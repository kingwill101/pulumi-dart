import 'package:pulumi/pulumi.dart' as pulumi;

/// Redemption policy of the Credit
enum CreditRedemptionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notApplicable("NotApplicable"),
  autoRedeem("AutoRedeem"),
  manualRedeem("ManualRedeem");

  static CreditRedemptionPolicy fromValue(String value) => switch (value) {
    "NotApplicable" => .notApplicable,
    "AutoRedeem" => .autoRedeem,
    "ManualRedeem" => .manualRedeem,
    _ => throw ArgumentError('Unknown CreditRedemptionPolicy value: $value'),
  };
}
