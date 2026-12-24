// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_helm_container_registry_settings.dart';

/// AkriConnectorTemplateHelmContainerRegistry properties.
class const AkriConnectorTemplateHelmContainerRegistry({
  /// The registry settings for the container registry.
  required final pulumi.Input<
    AkriConnectorTemplateHelmContainerRegistrySettings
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
            AkriConnectorTemplateHelmContainerRegistrySettings,
            Map<String, dynamic>
          >(containerRegistrySettings, (value) => value.toMap()),
      'registrySettingsType': registrySettingsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistrySettings: pulumi.decodeObjectInput(
        map['containerRegistrySettings'],
        AkriConnectorTemplateHelmContainerRegistrySettings.fromMap,
      ),
      registrySettingsType: pulumi.decodeInput(
        map['registrySettingsType'],
        pulumi.decodeString,
      ),
    );
  }
}
