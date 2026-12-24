// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_helm_delete_configuration.dart';
import 'akri_connector_template_helm_install_configuration.dart';
import 'akri_connector_template_helm_upgrade_configuration.dart';

/// AkriConnectorTemplateHelmAdvancedConfiguration properties.
class const AkriConnectorTemplateHelmAdvancedConfiguration({
  /// Delete operation configuration for the Helm chart.
  final pulumi.Input<AkriConnectorTemplateHelmDeleteConfiguration?>? delete,

  /// Install operation configuration for the Helm chart.
  final pulumi.Input<AkriConnectorTemplateHelmInstallConfiguration?>? install,

  /// Upgrade operation configuration for the Helm chart.
  final pulumi.Input<AkriConnectorTemplateHelmUpgradeConfiguration?>? upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delete':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateHelmDeleteConfiguration,
            Map<String, dynamic>
          >(delete, (value) => value.toMap()),
      'install':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateHelmInstallConfiguration,
            Map<String, dynamic>
          >(install, (value) => value.toMap()),
      'upgrade':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateHelmUpgradeConfiguration,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delete: pulumi.decodeOptionalObjectInput(
        map['delete'],
        AkriConnectorTemplateHelmDeleteConfiguration.fromMap,
      ),
      install: pulumi.decodeOptionalObjectInput(
        map['install'],
        AkriConnectorTemplateHelmInstallConfiguration.fromMap,
      ),
      upgrade: pulumi.decodeOptionalObjectInput(
        map['upgrade'],
        AkriConnectorTemplateHelmUpgradeConfiguration.fromMap,
      ),
    );
  }
}
