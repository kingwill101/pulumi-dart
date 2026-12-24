import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of connector.
enum ConnectorTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueCRM("CRM"),
  valueAzureBlob("AzureBlob"),
  valueSalesforce("Salesforce"),
  valueExchangeOnline("ExchangeOnline"),
  valueOutbound("Outbound");

  static ConnectorTypes fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "CRM" => .valueCRM,
    "AzureBlob" => .valueAzureBlob,
    "Salesforce" => .valueSalesforce,
    "ExchangeOnline" => .valueExchangeOnline,
    "Outbound" => .valueOutbound,
    _ => throw ArgumentError('Unknown ConnectorTypes value: $value'),
  };
}
