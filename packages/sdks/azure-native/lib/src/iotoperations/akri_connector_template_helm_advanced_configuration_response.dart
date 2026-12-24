// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_helm_delete_configuration_response.dart';
import 'akri_connector_template_helm_install_configuration_response.dart';
import 'akri_connector_template_helm_upgrade_configuration_response.dart';

/// AkriConnectorTemplateHelmAdvancedConfiguration properties.
class const AkriConnectorTemplateHelmAdvancedConfigurationResponse({
  /// Delete operation configuration for the Helm chart.
  final pulumi.Input<AkriConnectorTemplateHelmDeleteConfigurationResponse?>?
  delete,

  /// Install operation configuration for the Helm chart.
  final pulumi.Input<AkriConnectorTemplateHelmInstallConfigurationResponse?>?
  install,

  /// Upgrade operation configuration for the Helm chart.
  final pulumi.Input<AkriConnectorTemplateHelmUpgradeConfigurationResponse?>?
  upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delete':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateHelmDeleteConfigurationResponse,
            Map<String, dynamic>
          >(delete, (value) => value.toMap()),
      'install':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateHelmInstallConfigurationResponse,
            Map<String, dynamic>
          >(install, (value) => value.toMap()),
      'upgrade':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateHelmUpgradeConfigurationResponse,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delete: pulumi.decodeOptionalObjectInput(
        map['delete'],
        AkriConnectorTemplateHelmDeleteConfigurationResponse.fromMap,
      ),
      install: pulumi.decodeOptionalObjectInput(
        map['install'],
        AkriConnectorTemplateHelmInstallConfigurationResponse.fromMap,
      ),
      upgrade: pulumi.decodeOptionalObjectInput(
        map['upgrade'],
        AkriConnectorTemplateHelmUpgradeConfigurationResponse.fromMap,
      ),
    );
  }
}
