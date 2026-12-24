// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_helm_advanced_configuration_response.dart';

/// AkriConnectorTemplateHelmConfiguration properties.
class const AkriConnectorTemplateHelmConfigurationSettingsResponse({
  /// Advanced configuration for the Helm chart.
  /// Install, upgrade, and uninstall options for the helm chart such as atomic, wait, timeout, `wait_for_jobs`, and `disable_hooks`.
  final pulumi.Input<AkriConnectorTemplateHelmAdvancedConfigurationResponse?>?
  advancedConfiguration,

  /// The registry settings for the helm chart to be used.
  final pulumi.Input<dynamic>? registrySettings,

  /// The release name of the Helm chart.
  required final pulumi.Input<String> releaseName,

  /// The name of the repository
  required final pulumi.Input<String> repositoryName,

  /// A map of values to pass to the helm chart.
  final pulumi.Input<Map<String, String>?>? values,

  /// The version of the Helm chart.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateHelmAdvancedConfigurationResponse,
            Map<String, dynamic>
          >(advancedConfiguration, (value) => value.toMap()),
      'registrySettings': ?registrySettings,
      'releaseName': releaseName,
      'repositoryName': repositoryName,
      'values': ?values,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedConfiguration: pulumi.decodeOptionalObjectInput(
        map['advancedConfiguration'],
        AkriConnectorTemplateHelmAdvancedConfigurationResponse.fromMap,
      ),
      registrySettings: pulumi.decodeOptionalInput(
        map['registrySettings'],
        (value) => value,
      ),
      releaseName: pulumi.decodeInput(map['releaseName'], pulumi.decodeString),
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
