import 'package:pulumi/pulumi.dart' as pulumi;

/// Allows you to specify the type of endpoint. Set this to AzureDNSZone to create a large number of accounts in a single subscription, which creates accounts in an Azure DNS Zone and the endpoint URL will have an alphanumeric DNS Zone identifier.
enum DnsEndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueAzureDnsZone("AzureDnsZone");

  static DnsEndpointType fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "AzureDnsZone" => .valueAzureDnsZone,
    _ => throw ArgumentError('Unknown DnsEndpointType value: $value'),
  };
}
