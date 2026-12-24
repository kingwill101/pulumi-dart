// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateHelmRegistryEndpointRef properties.
class const AkriConnectorTemplateHelmRegistryEndpointRefResponse({
  /// The name of the registry endpoint.
  required final pulumi.Input<String> registryEndpointRef,

  /// AkriConnectorTemplateHelmRegistrySettingsType values.
  /// Expected value is 'RegistryEndpointRef'.
  required final pulumi.Input<String> registrySettingsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryEndpointRef': registryEndpointRef,
      'registrySettingsType': registrySettingsType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryEndpointRef: pulumi.decodeInput(
        map['registryEndpointRef'],
        pulumi.decodeString,
      ),
      registrySettingsType: pulumi.decodeInput(
        map['registrySettingsType'],
        pulumi.decodeString,
      ),
    );
  }
}
