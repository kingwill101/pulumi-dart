// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connectors_container_registry_settings_response.dart';

/// AkriConnectorsContainerRegistry properties.
class const AkriConnectorsContainerRegistryResponse({
  /// The registry settings for the container registry.
  required final pulumi.Input<AkriConnectorsContainerRegistrySettingsResponse>
  containerRegistrySettings,

  /// AkriConnectorsRegistrySettings properties.
  /// Expected value is 'ContainerRegistry'.
  required final pulumi.Input<String> registrySettingsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistrySettings':
          pulumi.Input.mapInputValue<
            AkriConnectorsContainerRegistrySettingsResponse,
            Map<String, dynamic>
          >(containerRegistrySettings, (value) => value.toMap()),
      'registrySettingsType': registrySettingsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistrySettings: pulumi.decodeObjectInput(
        map['containerRegistrySettings'],
        AkriConnectorsContainerRegistrySettingsResponse.fromMap,
      ),
      registrySettingsType: pulumi.decodeInput(
        map['registrySettingsType'],
        pulumi.decodeString,
      ),
    );
  }
}
