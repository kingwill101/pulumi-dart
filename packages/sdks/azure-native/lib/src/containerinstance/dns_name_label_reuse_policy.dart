import 'package:pulumi/pulumi.dart' as pulumi;

/// The value representing the security enum. The 'Unsecure' value is the default value if not selected and means the object's domain name label is not secured against subdomain takeover. The 'TenantReuse' value is the default value if selected and means the object's domain name label can be reused within the same tenant. The 'SubscriptionReuse' value means the object's domain name label can be reused within the same subscription. The 'ResourceGroupReuse' value means the object's domain name label can be reused within the same resource group. The 'NoReuse' value means the object's domain name label cannot be reused within the same resource group, subscription, or tenant.
enum DnsNameLabelReusePolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnsecure("Unsecure"),
  valueTenantReuse("TenantReuse"),
  valueSubscriptionReuse("SubscriptionReuse"),
  valueResourceGroupReuse("ResourceGroupReuse"),
  valueNoreuse("Noreuse");

  static DnsNameLabelReusePolicy fromValue(String value) => switch (value) {
    "Unsecure" => .valueUnsecure,
    "TenantReuse" => .valueTenantReuse,
    "SubscriptionReuse" => .valueSubscriptionReuse,
    "ResourceGroupReuse" => .valueResourceGroupReuse,
    "Noreuse" => .valueNoreuse,
    _ => throw ArgumentError('Unknown DnsNameLabelReusePolicy value: $value'),
  };
}
