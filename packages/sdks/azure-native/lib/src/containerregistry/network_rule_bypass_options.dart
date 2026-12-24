import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to allow trusted Azure services to access a network restricted registry.
enum NetworkRuleBypassOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureServices("AzureServices"),
  valueNone("None");

  static NetworkRuleBypassOptions fromValue(String value) => switch (value) {
    "AzureServices" => .valueAzureServices,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown NetworkRuleBypassOptions value: $value'),
  };
}
