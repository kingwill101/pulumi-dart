import 'package:pulumi/pulumi.dart' as pulumi;

/// The edition for the SSIS Integration Runtime
enum IntegrationRuntimeEdition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  enterprise("Enterprise");

  static IntegrationRuntimeEdition fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Enterprise" => .enterprise,
    _ => throw ArgumentError('Unknown IntegrationRuntimeEdition value: $value'),
  };
}
