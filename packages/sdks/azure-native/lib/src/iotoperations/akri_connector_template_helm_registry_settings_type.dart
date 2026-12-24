import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateHelmRegistrySettingsType values.
enum AkriConnectorTemplateHelmRegistrySettingsType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  registryEndpointRef("RegistryEndpointRef"),
  containerRegistry("ContainerRegistry");

  static AkriConnectorTemplateHelmRegistrySettingsType fromValue(
    String value,
  ) => switch (value) {
    "RegistryEndpointRef" => .registryEndpointRef,
    "ContainerRegistry" => .containerRegistry,
    _ => throw ArgumentError(
      'Unknown AkriConnectorTemplateHelmRegistrySettingsType value: $value',
    ),
  };
}
