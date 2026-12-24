import 'package:pulumi/pulumi.dart' as pulumi;

/// The domain name label scope. If a domain name label and a domain name label scope are specified, an A DNS record is created for the public IP in the Microsoft Azure DNS system with a hashed value includes in FQDN.
enum PublicIpAddressDnsSettingsDomainNameLabelScope(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueTenantReuse("TenantReuse"),
  valueSubscriptionReuse("SubscriptionReuse"),
  valueResourceGroupReuse("ResourceGroupReuse"),
  valueNoReuse("NoReuse");

  static PublicIpAddressDnsSettingsDomainNameLabelScope fromValue(
    String value,
  ) => switch (value) {
    "TenantReuse" => .valueTenantReuse,
    "SubscriptionReuse" => .valueSubscriptionReuse,
    "ResourceGroupReuse" => .valueResourceGroupReuse,
    "NoReuse" => .valueNoReuse,
    _ => throw ArgumentError(
      'Unknown PublicIpAddressDnsSettingsDomainNameLabelScope value: $value',
    ),
  };
}
