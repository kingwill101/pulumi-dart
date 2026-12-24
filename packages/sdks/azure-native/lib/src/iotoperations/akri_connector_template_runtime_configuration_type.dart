import 'package:pulumi/pulumi.dart' as pulumi;

/// Runtime configuration type for the Connector template.
enum AkriConnectorTemplateRuntimeConfigurationType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  helmConfiguration("HelmConfiguration"),
  managedConfiguration("ManagedConfiguration");

  static AkriConnectorTemplateRuntimeConfigurationType fromValue(
    String value,
  ) => switch (value) {
    "HelmConfiguration" => .helmConfiguration,
    "ManagedConfiguration" => .managedConfiguration,
    _ => throw ArgumentError(
      'Unknown AkriConnectorTemplateRuntimeConfigurationType value: $value',
    ),
  };
}
