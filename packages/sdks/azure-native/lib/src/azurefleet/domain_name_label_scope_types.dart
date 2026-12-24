import 'package:pulumi/pulumi.dart' as pulumi;

/// The Domain name label scope.The concatenation of the hashed domain name label
/// that generated according to the policy from domain name label scope and vm
/// index will be the domain name labels of the PublicIPAddress resources that will
/// be created
enum DomainNameLabelScopeTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tenantReuse("TenantReuse"),
  subscriptionReuse("SubscriptionReuse"),
  resourceGroupReuse("ResourceGroupReuse"),
  noReuse("NoReuse");

  static DomainNameLabelScopeTypes fromValue(String value) => switch (value) {
    "TenantReuse" => .tenantReuse,
    "SubscriptionReuse" => .subscriptionReuse,
    "ResourceGroupReuse" => .resourceGroupReuse,
    "NoReuse" => .noReuse,
    _ => throw ArgumentError('Unknown DomainNameLabelScopeTypes value: $value'),
  };
}
