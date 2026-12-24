// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'centralization_rule_for_organization_rule_destination_destination_metrics_configuration_backup_configuration.dart';

class const CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfiguration({
  /// Configuration block for metrics backup settings. See `destination_metrics_configuration.backup_configuration` Block below.
  final pulumi.Input<
    CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfigurationBackupConfiguration?
  >?
  backupConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfigurationBackupConfiguration,
            Map<String, dynamic>
          >(backupConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfiguration: pulumi.decodeOptionalObjectInput(
        map['backupConfiguration'],
        CentralizationRuleForOrganizationRuleDestinationDestinationMetricsConfigurationBackupConfiguration
            .fromMap,
      ),
    );
  }
}
