import 'package:pulumi/pulumi.dart' as pulumi;

/// Setting for trusted services.
enum ByPassSelection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueAzureServices("AzureServices");

  static ByPassSelection fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "AzureServices" => .valueAzureServices,
    _ => throw ArgumentError('Unknown ByPassSelection value: $value'),
  };
}
