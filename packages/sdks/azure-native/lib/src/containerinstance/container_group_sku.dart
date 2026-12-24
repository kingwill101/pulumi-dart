import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU for a container group.
enum ContainerGroupSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueDedicated("Dedicated"),
  valueConfidential("Confidential");

  static ContainerGroupSku fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Dedicated" => .valueDedicated,
    "Confidential" => .valueConfidential,
    _ => throw ArgumentError('Unknown ContainerGroupSku value: $value'),
  };
}
