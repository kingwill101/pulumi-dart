import 'package:pulumi/pulumi.dart' as pulumi;

enum BudgetOwnershipScopeBillingbudgetsV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ownershipScopeUnspecified("OWNERSHIP_SCOPE_UNSPECIFIED"),
  allUsers("ALL_USERS"),
  billingAccount("BILLING_ACCOUNT");

  static BudgetOwnershipScopeBillingbudgetsV1beta1 fromValue(String value) =>
      switch (value) {
        "OWNERSHIP_SCOPE_UNSPECIFIED" => .ownershipScopeUnspecified,
        "ALL_USERS" => .allUsers,
        "BILLING_ACCOUNT" => .billingAccount,
        _ => throw ArgumentError(
          'Unknown BudgetOwnershipScopeBillingbudgetsV1beta1 value: $value',
        ),
      };
}
