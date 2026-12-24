import 'package:pulumi/pulumi.dart' as pulumi;

/// The scope type
enum ScopeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serverGroupId("ServerGroupId"),
  azureResourceGraphQuery("AzureResourceGraphQuery");

  static ScopeType fromValue(String value) => switch (value) {
    "ServerGroupId" => .serverGroupId,
    "AzureResourceGraphQuery" => .azureResourceGraphQuery,
    _ => throw ArgumentError('Unknown ScopeType value: $value'),
  };
}
