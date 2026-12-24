import 'package:pulumi/pulumi.dart' as pulumi;

/// The Domain name label scope of the PublicIPAddress resources that will be created. The generated name label is the concatenation of the hashed domain name label with policy according to the domain name label scope and vm network profile unique ID.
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
