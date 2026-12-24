import 'package:pulumi/pulumi.dart' as pulumi;

/// The state determines whether subscriptions and licenses can be provisioned in the associated tenant. It can be set to 'Pending' to initiate a billing request.
enum ProvisioningTenantState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  other("Other"),
  notRequested("NotRequested"),
  active("Active"),
  pending("Pending"),
  billingRequestExpired("BillingRequestExpired"),
  billingRequestDeclined("BillingRequestDeclined"),
  revoked("Revoked");

  static ProvisioningTenantState fromValue(String value) => switch (value) {
    "Other" => .other,
    "NotRequested" => .notRequested,
    "Active" => .active,
    "Pending" => .pending,
    "BillingRequestExpired" => .billingRequestExpired,
    "BillingRequestDeclined" => .billingRequestDeclined,
    "Revoked" => .revoked,
    _ => throw ArgumentError('Unknown ProvisioningTenantState value: $value'),
  };
}
