import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates what services are allowed to bypass firewall checks.
enum NetworkAclBypass(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueAzureServices("AzureServices");

  static NetworkAclBypass fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "AzureServices" => .valueAzureServices,
    _ => throw ArgumentError('Unknown NetworkAclBypass value: $value'),
  };
}
