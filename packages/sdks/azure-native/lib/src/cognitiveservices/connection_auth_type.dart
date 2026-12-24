import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication type of the connection target
enum ConnectionAuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePAT("PAT"),
  valueManagedIdentity("ManagedIdentity"),
  valueUsernamePassword("UsernamePassword"),
  valueNone("None"),
  valueSAS("SAS"),
  valueAccountKey("AccountKey"),
  valueServicePrincipal("ServicePrincipal"),
  valueAccessKey("AccessKey"),
  valueApiKey("ApiKey"),
  valueCustomKeys("CustomKeys"),
  valueOAuth2("OAuth2"),
  valueAAD("AAD");

  static ConnectionAuthType fromValue(String value) => switch (value) {
    "PAT" => .valuePAT,
    "ManagedIdentity" => .valueManagedIdentity,
    "UsernamePassword" => .valueUsernamePassword,
    "None" => .valueNone,
    "SAS" => .valueSAS,
    "AccountKey" => .valueAccountKey,
    "ServicePrincipal" => .valueServicePrincipal,
    "AccessKey" => .valueAccessKey,
    "ApiKey" => .valueApiKey,
    "CustomKeys" => .valueCustomKeys,
    "OAuth2" => .valueOAuth2,
    "AAD" => .valueAAD,
    _ => throw ArgumentError('Unknown ConnectionAuthType value: $value'),
  };
}
