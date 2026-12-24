import 'package:pulumi/pulumi.dart' as pulumi;

/// Target DNS type (would be used for migration)
enum DnsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureDns("AzureDns"),
  valueDefaultDomainRegistrarDns("DefaultDomainRegistrarDns");

  static DnsType fromValue(String value) => switch (value) {
    "AzureDns" => .valueAzureDns,
    "DefaultDomainRegistrarDns" => .valueDefaultDomainRegistrarDns,
    _ => throw ArgumentError('Unknown DnsType value: $value'),
  };
}
