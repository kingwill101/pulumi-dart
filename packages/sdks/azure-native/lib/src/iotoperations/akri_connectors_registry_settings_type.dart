import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorsRegistrySettings properties.
enum AkriConnectorsRegistrySettingsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  registryEndpointRef("RegistryEndpointRef"),
  containerRegistry("ContainerRegistry");

  static AkriConnectorsRegistrySettingsType fromValue(String value) =>
      switch (value) {
        "RegistryEndpointRef" => .registryEndpointRef,
        "ContainerRegistry" => .containerRegistry,
        _ => throw ArgumentError(
          'Unknown AkriConnectorsRegistrySettingsType value: $value',
        ),
      };
}
