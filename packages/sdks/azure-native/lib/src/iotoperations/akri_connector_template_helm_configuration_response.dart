// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_helm_configuration_settings_response.dart';

/// AkriConnectorTemplateHelmConfiguration properties.
class const AkriConnectorTemplateHelmConfigurationResponse({
  /// The Helm configuration settings.
  required final pulumi.Input<
    AkriConnectorTemplateHelmConfigurationSettingsResponse
  >
  helmConfigurationSettings,

  /// Runtime configuration types.
  /// Expected value is 'HelmConfiguration'.
  required final pulumi.Input<String> runtimeConfigurationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'helmConfigurationSettings':
          pulumi.Input.mapInputValue<
            AkriConnectorTemplateHelmConfigurationSettingsResponse,
            Map<String, dynamic>
          >(helmConfigurationSettings, (value) => value.toMap()),
      'runtimeConfigurationType': runtimeConfigurationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      helmConfigurationSettings: pulumi.decodeObjectInput(
        map['helmConfigurationSettings'],
        AkriConnectorTemplateHelmConfigurationSettingsResponse.fromMap,
      ),
      runtimeConfigurationType: pulumi.decodeInput(
        map['runtimeConfigurationType'],
        pulumi.decodeString,
      ),
    );
  }
}
