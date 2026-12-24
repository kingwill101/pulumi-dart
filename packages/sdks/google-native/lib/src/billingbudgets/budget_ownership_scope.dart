import 'package:pulumi/pulumi.dart' as pulumi;

enum BudgetOwnershipScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ownershipScopeUnspecified("OWNERSHIP_SCOPE_UNSPECIFIED"),
  allUsers("ALL_USERS"),
  billingAccount("BILLING_ACCOUNT");

  static BudgetOwnershipScope fromValue(String value) => switch (value) {
    "OWNERSHIP_SCOPE_UNSPECIFIED" => .ownershipScopeUnspecified,
    "ALL_USERS" => .allUsers,
    "BILLING_ACCOUNT" => .billingAccount,
    _ => throw ArgumentError('Unknown BudgetOwnershipScope value: $value'),
  };
}
