import 'package:pulumi/pulumi.dart' as pulumi;

/// The edition for the SSIS Integration Runtime
enum IntegrationRuntimeEdition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueEnterprise("Enterprise");

  static IntegrationRuntimeEdition fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Enterprise" => .valueEnterprise,
    _ => throw ArgumentError('Unknown IntegrationRuntimeEdition value: $value'),
  };
}
