import 'package:pulumi/pulumi.dart' as pulumi;

/// Tells what traffic can bypass network rules. This can be 'AzureServices' or 'None'.  If not specified the default is 'AzureServices'.
enum NetworkRuleBypassOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureServices("AzureServices"),
  none("None");

  static NetworkRuleBypassOptions fromValue(String value) => switch (value) {
    "AzureServices" => .azureServices,
    "None" => .none,
    _ => throw ArgumentError('Unknown NetworkRuleBypassOptions value: $value'),
  };
}
