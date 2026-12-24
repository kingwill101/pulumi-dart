import 'package:pulumi/pulumi.dart' as pulumi;

/// List of applied scopes supported for discounts.
enum DiscountAppliedScopeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  billingAccount("BillingAccount"),
  billingProfile("BillingProfile"),
  customer("Customer");

  static DiscountAppliedScopeType fromValue(String value) => switch (value) {
    "BillingAccount" => .billingAccount,
    "BillingProfile" => .billingProfile,
    "Customer" => .customer,
    _ => throw ArgumentError('Unknown DiscountAppliedScopeType value: $value'),
  };
}
