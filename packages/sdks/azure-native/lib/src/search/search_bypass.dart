import 'package:pulumi/pulumi.dart' as pulumi;

/// Possible origins of inbound traffic that can bypass the rules defined in the 'ipRules' section.
enum SearchBypass(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  azureServices("AzureServices");

  static SearchBypass fromValue(String value) => switch (value) {
    "None" => .none,
    "AzureServices" => .azureServices,
    _ => throw ArgumentError('Unknown SearchBypass value: $value'),
  };
}
