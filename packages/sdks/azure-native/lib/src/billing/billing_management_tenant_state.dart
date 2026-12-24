import 'package:pulumi/pulumi.dart' as pulumi;

/// The state determines whether users from the associated tenant can be assigned roles for commerce activities like viewing and downloading invoices, managing payments, and making purchases.
enum BillingManagementTenantState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  other("Other"),
  notAllowed("NotAllowed"),
  active("Active"),
  revoked("Revoked");

  static BillingManagementTenantState fromValue(String value) =>
      switch (value) {
        "Other" => .other,
        "NotAllowed" => .notAllowed,
        "Active" => .active,
        "Revoked" => .revoked,
        _ => throw ArgumentError(
          'Unknown BillingManagementTenantState value: $value',
        ),
      };
}
