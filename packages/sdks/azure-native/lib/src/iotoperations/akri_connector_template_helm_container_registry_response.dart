// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_helm_container_registry_settings_response.dart';

/// AkriConnectorTemplateHelmContainerRegistry properties.
class const AkriConnectorTemplateHelmContainerRegistryResponse({
  /// The registry settings for the container registry.
  required final pulumi.Input<
    AkriConnectorTemplateHelmContainerRegistrySettingsResponse
  >
  containerRegistrySettings,

  /// AkriConnectorTemplateHelmRegistrySettingsType values.
  /// Expected value is 'ContainerRegistry'.
  required final pulumi.Input<String> registrySettingsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistrySettings':
          pulumi.Input.mapInputValue<
            AkriConnectorTemplateHelmContainerRegistrySettingsResponse,
            Map<String, dynamic>
          >(containerRegistrySettings, (value) => value.toMap()),
      'registrySettingsType': registrySettingsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistrySettings: pulumi.decodeObjectInput(
        map['containerRegistrySettings'],
        AkriConnectorTemplateHelmContainerRegistrySettingsResponse.fromMap,
      ),
      registrySettingsType: pulumi.decodeInput(
        map['registrySettingsType'],
        pulumi.decodeString,
      ),
    );
  }
}
